From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] libdivide: init at 5.4.0
Date: Tue, 29 Dec 2026 20:23:24 +0000
Message-ID: <609091.patch.2b2ada4d5976@nixpkgs.nixlore.dev>
In-Reply-To: <609091@nixpkgs.nixlore.dev>
References: <609091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609091/commits/2b2ada4d59760a74339aedae1e943f0a2e6262ad
X-GitHub-Login: charmoniumQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libdivide/package.nix | 32 +++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/li/libdivide/package.nix

diff --git a/pkgs/by-name/li/libdivide/package.nix b/pkgs/by-name/li/libdivide/package.nix
new file mode 100644
index 000000000000..7c567cf9e405
--- /dev/null
+++ b/pkgs/by-name/li/libdivide/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  pkgs,
+  clangStdenv,
+  cmake,
+}:
+
+clangStdenv.mkDerivation rec {
+  pname = "libdivide";
+  version = "5.4.0";
+
+  src = pkgs.fetchFromGitHub {
+    owner = "ridiculousfish";
+    repo = "libdivide";
+    tag = "v${version}";
+    hash = "sha256-caEHdgSW3I0onp/XErXtduckpFCXwrcCvMctdtJKfh8=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  meta = {
+    description = "Fast integer division by constants";
+    homepage = "https://github.com/ridiculousfish/libdivide";
+    license = [
+      lib.licenses.boost
+      lib.licenses.zlib
+    ];
+    platforms = lib.platforms.linux;
+    maintainers = [ ];
+  };
+}
+
