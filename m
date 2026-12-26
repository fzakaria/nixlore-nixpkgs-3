From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] sable-next-server: init at 26.12.3
Date: Sat, 26 Dec 2026 17:56:57 +0000
Message-ID: <607711.patch.992834a5b871@nixpkgs.nixlore.dev>
In-Reply-To: <607711@nixpkgs.nixlore.dev>
References: <607711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607711/commits/992834a5b87181adfb120f600cb5b564a565ec08
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sable-next-server/package.nix | 74 +++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/sa/sable-next-server/package.nix

diff --git a/pkgs/by-name/sa/sable-next-server/package.nix b/pkgs/by-name/sa/sable-next-server/package.nix
new file mode 100644
index 000000000000..508f625c13cd
--- /dev/null
+++ b/pkgs/by-name/sa/sable-next-server/package.nix
@@ -0,0 +1,74 @@
+{
+  sable-next-unwrapped,
+  rustPlatform,
+  aws-lc,
+  cacert,
+  gdk-pixbuf,
+  glib,
+  gtk3,
+  openssl,
+  pango,
+  pkg-config,
+  sqlcipher,
+  zstd,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "sable-next-server";
+  inherit (sable-next-unwrapped)
+    version
+    src
+    patches
+    cargoDeps
+    ;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    aws-lc
+    # It is sad that the server has to depend on desktop stuff, but because of Sable's dependency
+    # graph this currently cannot be solved
+    gdk-pixbuf
+    glib
+    gtk3
+    openssl
+    pango
+    sqlcipher
+    zstd
+  ];
+
+  nativeCheckInputs = [
+    cacert
+  ];
+
+  cargoBuildFlags = [
+    "-p"
+    "sable-server"
+  ];
+
+  buildAndTestSubdir = "crates/sable-server";
+
+  env = {
+    LIBSQLITE3_SYS_USE_PKG_CONFIG = true;
+    SABLE_BUILD_FLAVOR = "stable";
+    VERSION = finalAttrs.version;
+    ZSTD_SYS_USE_PKG_CONFIG = true;
+  };
+
+  meta = {
+    inherit (sable-next-unwrapped.meta)
+      description
+      homepage
+      changelog
+      license
+      maintainers
+      ;
+
+    mainProgram = "sable-server";
+  };
+})
