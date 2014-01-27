From: "Oliver Charles" <ollie@ocharles.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmlindent: New expression
Date: Mon, 27 Jan 2014 14:33:30 +0000
Message-ID: <1613.patch.416e7bfaff56@nixpkgs.nixlore.dev>
In-Reply-To: <1613@nixpkgs.nixlore.dev>
References: <1613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1613/commits/416e7bfaff5661818aa0fcebba32413167c47c00
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/xmlindent/default.nix | 17 +++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/development/web/xmlindent/default.nix

diff --git a/pkgs/development/web/xmlindent/default.nix b/pkgs/development/web/xmlindent/default.nix
new file mode 100644
index 000000000000..a29811dc264e
--- /dev/null
+++ b/pkgs/development/web/xmlindent/default.nix
@@ -0,0 +1,17 @@
+{ stdenv, fetchurl, flex }:
+stdenv.mkDerivation {
+  name = "xmlindent-0.2.17";
+  src = fetchurl {
+    url = http://downloads.sourceforge.net/project/xmlindent/xmlindent/0.2.17/xmlindent-0.2.17.tar.gz;
+    sha256 = "0k15rxh51a5r4bvfm6c4syxls8al96cx60a9mn6pn24nns3nh3rs";
+  };
+  buildInputs = [ flex ];
+  preConfigure = ''
+    substituteInPlace Makefile --replace "PREFIX=/usr/local" "PREFIX=$out"
+  '';
+  meta = {
+    license = stdenv.lib.licenses.gpl3;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.ocharles ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 87fbffa27279..21e7ff25520d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3480,6 +3480,8 @@ let
 
   csslint = callPackage ../development/web/csslint { };
 
+  xmlindent = callPackage ../development/web/xmlindent {};
+
   libcxx = callPackage ../development/libraries/libc++ { stdenv = pkgs.clangStdenv; };
   libcxxabi = callPackage ../development/libraries/libc++abi { stdenv = pkgs.clangStdenv; };
 
