From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] darwin.resolvconf-shim: init at 0
Date: Tue, 22 Dec 2026 08:02:00 +0000
Message-ID: <605899.patch.93fcf7998f56@nixpkgs.nixlore.dev>
In-Reply-To: <605899@nixpkgs.nixlore.dev>
References: <605899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605899/commits/93fcf7998f5673e4a31a67f14b327ba2bfa81ae8
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (DeepSeek V4.1 Flash 1214)
---
 .../by-name/re/resolvconf-shim/package.nix    |  36 +++++
 .../re/resolvconf-shim/resolvconf-shim.c      | 127 ++++++++++++++++++
 2 files changed, 163 insertions(+)
 create mode 100644 pkgs/os-specific/darwin/by-name/re/resolvconf-shim/package.nix
 create mode 100644 pkgs/os-specific/darwin/by-name/re/resolvconf-shim/resolvconf-shim.c

diff --git a/pkgs/os-specific/darwin/by-name/re/resolvconf-shim/package.nix b/pkgs/os-specific/darwin/by-name/re/resolvconf-shim/package.nix
new file mode 100644
index 000000000000..1af8eee92bd0
--- /dev/null
+++ b/pkgs/os-specific/darwin/by-name/re/resolvconf-shim/package.nix
@@ -0,0 +1,36 @@
+{
+  stdenv,
+  lib,
+}:
+stdenv.mkDerivation {
+  pname = "resolvconf-shim";
+  version = "0";
+
+  src = ./resolvconf-shim.c;
+  dontUnpack = true;
+
+  buildPhase = ''
+    runHook preBuild
+    clang -dynamiclib -o resolvconf-shim.dylib $src \
+      -framework CoreFoundation \
+      -framework SystemConfiguration
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/lib/
+    mv resolvconf-shim.dylib $out/lib/
+    runHook postInstall
+  '';
+
+  meta = {
+    platforms = lib.platforms.darwin;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ DimitarNestorov ];
+    description = "DYLD_INSERT_LIBRARIES library to intercept `com.apple.SystemConfiguration.configd` lookups";
+    longDescription = ''
+      Sandboxed macOS builds cannot mach-lookup `com.apple.SystemConfiguration.configd` (SCDynamicStore calls fail). Serve DNS server addresses from `/etc/resolv.conf` instead.
+    '';
+  };
+}
diff --git a/pkgs/os-specific/darwin/by-name/re/resolvconf-shim/resolvconf-shim.c b/pkgs/os-specific/darwin/by-name/re/resolvconf-shim/resolvconf-shim.c
new file mode 100644
index 000000000000..6927cbc1f6f3
--- /dev/null
+++ b/pkgs/os-specific/darwin/by-name/re/resolvconf-shim/resolvconf-shim.c
@@ -0,0 +1,127 @@
+#define _POSIX_C_SOURCE 200809L
+
+#include <CoreFoundation/CoreFoundation.h>
+#include <SystemConfiguration/SystemConfiguration.h>
+
+#include <arpa/inet.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+
+/* The caller only CFReleases this handle, so any CFType works as a store. */
+static SCDynamicStoreRef fake_store_create(
+    CFAllocatorRef allocator,
+    CFStringRef name,
+    CFDictionaryRef store_options,
+    SCDynamicStoreCallBack callout,
+    SCDynamicStoreContext *context)
+{
+    (void)name;
+    (void)store_options;
+    (void)callout;
+    (void)context;
+
+    return (SCDynamicStoreRef)CFStringCreateWithCString(
+        allocator, "fake-store", kCFStringEncodingUTF8);
+}
+
+static int is_ip_address(const char *address)
+{
+    struct in6_addr parsed;
+    return inet_pton(AF_INET, address, &parsed) == 1 ||
+           inet_pton(AF_INET6, address, &parsed) == 1;
+}
+
+static void append_nameserver(CFMutableArrayRef servers, const char *address)
+{
+    if (!is_ip_address(address))
+        return;
+
+    CFStringRef server = CFStringCreateWithCString(
+        kCFAllocatorDefault, address, kCFStringEncodingUTF8);
+    if (server == NULL)
+        return;
+
+    CFArrayAppendValue(servers, server);
+    CFRelease(server);
+}
+
+static CFMutableArrayRef read_resolv_conf_nameservers(void)
+{
+    CFMutableArrayRef servers = CFArrayCreateMutable(
+        kCFAllocatorDefault, 0, &kCFTypeArrayCallBacks);
+    if (servers == NULL)
+        return NULL;
+
+    FILE *file = fopen("/etc/resolv.conf", "r");
+    if (file == NULL) {
+        CFRelease(servers);
+        return NULL;
+    }
+
+    char *line = NULL;
+    size_t line_capacity = 0;
+
+    while (getline(&line, &line_capacity, file) != -1) {
+        char *saveptr = NULL;
+        const char *keyword = strtok_r(line, " \t\r\n", &saveptr);
+        const char *address = strtok_r(NULL, " \t\r\n", &saveptr);
+
+        if (keyword != NULL && address != NULL &&
+            strcmp(keyword, "nameserver") == 0)
+            append_nameserver(servers, address);
+    }
+
+    free(line);
+    fclose(file);
+    return servers;
+}
+
+static CFDictionaryRef create_dns_config(CFArrayRef servers)
+{
+    const void *keys[] = { CFSTR("ServerAddresses") };
+    const void *values[] = { servers };
+
+    return CFDictionaryCreate(
+        kCFAllocatorDefault,
+        keys,
+        values,
+        1,
+        &kCFTypeDictionaryKeyCallBacks,
+        &kCFTypeDictionaryValueCallBacks);
+}
+
+static CFPropertyListRef fake_store_copy_value(
+    SCDynamicStoreRef store,
+    CFStringRef key)
+{
+    (void)store;
+
+    if (!CFEqual(key, CFSTR("State:/Network/Global/DNS")))
+        return NULL;
+
+    CFMutableArrayRef servers = read_resolv_conf_nameservers();
+    if (servers == NULL || CFArrayGetCount(servers) == 0) {
+        if (servers != NULL)
+            CFRelease(servers);
+        return NULL;
+    }
+
+    CFDictionaryRef dns_config = create_dns_config(servers);
+    CFRelease(servers);
+    return dns_config;
+}
+
+/* Replace calls to `replacee` with calls to `replacement` at load time. */
+#define DYLD_INTERPOSE(replacement, replacee) \
+    __attribute__((used)) static struct { \
+        const void *replacement; \
+        const void *replacee; \
+    } _interpose_##replacee \
+        __attribute__((section("__DATA,__interpose"))) = { \
+            (const void *)&replacement, \
+            (const void *)&replacee \
+        };
+
+DYLD_INTERPOSE(fake_store_create, SCDynamicStoreCreateWithOptions)
+DYLD_INTERPOSE(fake_store_copy_value, SCDynamicStoreCopyValue)
