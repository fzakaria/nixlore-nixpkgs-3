From: "Bignaux Ronan" <ronan@aimao.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quickbms: init at 0.10.1
Date: Tue, 25 Feb 2020 13:41:55 +0000
Message-ID: <81023.patch.2cba3861b483@nixpkgs.nixlore.dev>
In-Reply-To: <81023@nixpkgs.nixlore.dev>
References: <81023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81023/commits/2cba3861b4833fbca683deb5c60ba2aa8a57743e
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/quickbms/default.nix        | 25 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/tools/parsing/quickbms/default.nix

diff --git a/pkgs/development/tools/parsing/quickbms/default.nix b/pkgs/development/tools/parsing/quickbms/default.nix
new file mode 100644
index 000000000000..f8859992d500
--- /dev/null
+++ b/pkgs/development/tools/parsing/quickbms/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, fetchurl, pkgconfig, unzip, lzo, bzip2, zlib, openssl }:
+
+with stdenv.lib;
+stdenv.mkDerivation rec {
+  version = "0.10.1";
+  pname = "quickbms";
+
+  src = fetchurl {
+    url = "http://aluigi.zenhax.com/papers/quickbms-src-${version}.zip";
+    sha256 = "172588jc60irrafjwz4dhy0h08hc7s5c68mmq5v6140yv3f9ixc0";
+  };
+
+  nativeBuildInputs = [ unzip ];
+  buildInputs = [ lzo bzip2 zlib openssl ];
+
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  meta = {
+    description = "Files extractor and reimporter, archives and file formats parser";
+    homepage = "http://quickbms.com";
+    license = licenses.gpl2;
+    maintainers = [ maintainers.genesis ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e351a5f90642..f2ddb2699b34 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6012,6 +6012,8 @@ in
 
   qtikz = libsForQt5.callPackage ../applications/graphics/ktikz { };
 
+  quickbms = pkgsi686Linux.callPackage ../development/tools/parsing/quickbms { };
+
   quickjs = callPackage ../development/interpreters/quickjs { };
 
   quickserve = callPackage ../tools/networking/quickserve { };
