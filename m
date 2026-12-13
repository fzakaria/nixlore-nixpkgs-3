From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zig: fix fetchDeps in the darwin sandbox
Date: Sun, 13 Dec 2026 20:32:07 +0000
Message-ID: <602006.patch.6e94fba45b85@nixpkgs.nixlore.dev>
In-Reply-To: <602006@nixpkgs.nixlore.dev>
References: <602006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602006/commits/6e94fba45b85db6e15d374f840b241a42154f6e5
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/development/compilers/zig/fetcher.nix         |  3 +++
 pkgs/development/compilers/zig/generic.nix         | 14 +++++++++++++-
 .../patches/skip-unreadable-keychains-0.14.patch   | 13 +++++++++++++
 .../patches/skip-unreadable-keychains-0.16.patch   | 12 ++++++++++++
 4 files changed, 41 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/compilers/zig/patches/skip-unreadable-keychains-0.14.patch
 create mode 100644 pkgs/development/compilers/zig/patches/skip-unreadable-keychains-0.16.patch

diff --git a/pkgs/development/compilers/zig/fetcher.nix b/pkgs/development/compilers/zig/fetcher.nix
index 9624d5a8b13a..6818e3f0e7f0 100644
--- a/pkgs/development/compilers/zig/fetcher.nix
+++ b/pkgs/development/compilers/zig/fetcher.nix
@@ -17,6 +17,9 @@ runCommand "${name}-zig-deps"
 
     nativeBuildInputs = [ zig ];
 
+    # Zig reads the root certificates from this keychain on Darwin
+    __impureHostDeps = [ "/System/Library/Keychains/SystemRootCertificates.keychain" ];
+
     outputHashAlgo = if hash == "" then "sha256" else null;
     outputHashMode = "recursive";
     outputHash = hash;
diff --git a/pkgs/development/compilers/zig/generic.nix b/pkgs/development/compilers/zig/generic.nix
index d300608b5d15..82d54689f9b5 100644
--- a/pkgs/development/compilers/zig/generic.nix
+++ b/pkgs/development/compilers/zig/generic.nix
@@ -30,7 +30,19 @@ stdenv.mkDerivation (finalAttrs: {
     inherit hash;
   };
 
-  patches = args.patches or [ ];
+  patches =
+    args.patches or [ ]
+    # The Darwin sandbox denies reading /Library/Keychains/System.keychain,
+    # which made every TLS connection fail with CertificateBundleLoadFailure,
+    # such as those of zig.fetchDeps.  Skip keychains that cannot be read.
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      (
+        if lib.versionAtLeast version "0.16" then
+          ./patches/skip-unreadable-keychains-0.16.patch
+        else
+          ./patches/skip-unreadable-keychains-0.14.patch
+      )
+    ];
 
   nativeBuildInputs = [
     cmake
diff --git a/pkgs/development/compilers/zig/patches/skip-unreadable-keychains-0.14.patch b/pkgs/development/compilers/zig/patches/skip-unreadable-keychains-0.14.patch
new file mode 100644
index 000000000000..1d0a6fa48f02
--- /dev/null
+++ b/pkgs/development/compilers/zig/patches/skip-unreadable-keychains-0.14.patch
@@ -0,0 +1,13 @@
+--- a/lib/std/crypto/Certificate/Bundle/macos.zig
++++ b/lib/std/crypto/Certificate/Bundle/macos.zig
+@@ -17,7 +17,9 @@
+     };
+ 
+     for (keychainPaths) |keychainPath| {
+-        const file = try fs.openFileAbsolute(keychainPath, .{});
++        // Skip keychains that cannot be opened, such as
++        // /Library/Keychains/System.keychain in the Nix sandbox.
++        const file = fs.openFileAbsolute(keychainPath, .{}) catch continue;
+         defer file.close();
+ 
+         const bytes = try file.readToEndAlloc(gpa, std.math.maxInt(u32));
diff --git a/pkgs/development/compilers/zig/patches/skip-unreadable-keychains-0.16.patch b/pkgs/development/compilers/zig/patches/skip-unreadable-keychains-0.16.patch
new file mode 100644
index 000000000000..f415f8b32d37
--- /dev/null
+++ b/pkgs/development/compilers/zig/patches/skip-unreadable-keychains-0.16.patch
@@ -0,0 +1,12 @@
+--- a/lib/std/crypto/Certificate/Bundle/macos.zig
++++ b/lib/std/crypto/Certificate/Bundle/macos.zig
+@@ -19,6 +19,9 @@
+ 
+     for (keychain_paths) |keychain_path| {
+         const bytes = Io.Dir.cwd().readFileAlloc(io, keychain_path, gpa, .limited(std.math.maxInt(u32))) catch |err| switch (err) {
++            // Skip keychains that cannot be read, such as
++            // /Library/Keychains/System.keychain in the Nix sandbox.
++            error.FileNotFound, error.AccessDenied, error.PermissionDenied => continue,
+             error.StreamTooLong => return error.FileTooBig,
+             else => |e| return e,
+         };
