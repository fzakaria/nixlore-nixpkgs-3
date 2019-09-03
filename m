From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tacacs+: tacacs+ -> tacacsplus
Date: Tue, 03 Sep 2019 20:31:39 +0000
Message-ID: <68027.patch.05ee758d79e5@nixpkgs.nixlore.dev>
In-Reply-To: <68027@nixpkgs.nixlore.dev>
References: <68027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68027/commits/05ee758d79e5709d5fb667ecfd1d98f586ca2912
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/tacacs+/default.nix    | 22 ----------------------
 pkgs/servers/tacacsplus/default.nix | 22 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 +-
 3 files changed, 23 insertions(+), 23 deletions(-)
 delete mode 100644 pkgs/servers/tacacs+/default.nix
 create mode 100644 pkgs/servers/tacacsplus/default.nix

diff --git a/pkgs/servers/tacacs+/default.nix b/pkgs/servers/tacacs+/default.nix
deleted file mode 100644
index 01d8affd1e85..000000000000
--- a/pkgs/servers/tacacs+/default.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{ stdenv, fetchurl, tcp_wrappers, flex, bison, perl }:
-
-stdenv.mkDerivation rec {
-  pname = "tacacs+";
-  version = "4.0.4.28";
-
-  src = fetchurl {
-    url = "ftp://ftp.shrubbery.net/pub/tac_plus/tacacs-F${version}.tar.gz";
-    sha256 = "17i18z3s58c8yy8jxp01q3hzz5nirs4cjxms18zzkli6ip4jszql";
-  };
-
-  nativeBuildInputs = [ flex bison ];
-  buildInputs = [ tcp_wrappers perl ];
-
-  meta = with stdenv.lib; {
-    description = "A protocol for authentication, authorization and accounting (AAA) services for routers and network devices";
-    homepage = "http://www.shrubbery.net/tac_plus/";
-    license = licenses.free;
-    maintainers = [ maintainers."0x4A6F" ];
-    platforms = with platforms; linux;
-  };
-}
diff --git a/pkgs/servers/tacacsplus/default.nix b/pkgs/servers/tacacsplus/default.nix
new file mode 100644
index 000000000000..400298d15d58
--- /dev/null
+++ b/pkgs/servers/tacacsplus/default.nix
@@ -0,0 +1,22 @@
+{ stdenv, fetchurl, tcp_wrappers, flex, bison, perl }:
+
+stdenv.mkDerivation rec {
+  pname = "tacacsplus";
+  version = "4.0.4.28";
+
+  src = fetchurl {
+    url = "ftp://ftp.shrubbery.net/pub/tac_plus/tacacs-F${version}.tar.gz";
+    sha256 = "17i18z3s58c8yy8jxp01q3hzz5nirs4cjxms18zzkli6ip4jszql";
+  };
+
+  nativeBuildInputs = [ flex bison ];
+  buildInputs = [ tcp_wrappers perl ];
+
+  meta = with stdenv.lib; {
+    description = "A protocol for authentication, authorization and accounting (AAA) services for routers and network devices";
+    homepage = "http://www.shrubbery.net/tac_plus/";
+    license = licenses.free;
+    maintainers = [ maintainers."0x4A6F" ];
+    platforms = with platforms; linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5045c8894f24..1623ddf7d8f1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7851,7 +7851,7 @@ in
   psc-package = haskell.lib.justStaticExecutables
     (haskellPackages.callPackage ../development/compilers/purescript/psc-package { });
 
-  "tacacs+" = callPackage ../servers/tacacs+ { };
+  tacacsplus = callPackage ../servers/tacacsplus { };
 
   tamarin-prover =
     (haskellPackages.callPackage ../applications/science/logic/tamarin-prover {
