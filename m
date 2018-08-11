From: "Bruno Chevalier" <bchevalier@nalys-group.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] csptr: init at 2.0.4
Date: Sat, 11 Aug 2018 18:03:11 +0000
Message-ID: <44911.patch.fe6912ecf3fa@nixpkgs.nixlore.dev>
In-Reply-To: <44911@nixpkgs.nixlore.dev>
References: <44911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44911/commits/fe6912ecf3fa15898503eb24495af3601364fbad
X-GitHub-Login: BrunoChevalier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/csptr/default.nix | 21 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/libraries/csptr/default.nix

diff --git a/pkgs/development/libraries/csptr/default.nix b/pkgs/development/libraries/csptr/default.nix
new file mode 100644
index 000000000000..c71cf098bcf5
--- /dev/null
+++ b/pkgs/development/libraries/csptr/default.nix
@@ -0,0 +1,21 @@
+{stdenv, fetchFromGitHub, cmake} :
+
+stdenv.mkDerivation {
+  name = "csptr-2.0.4";
+  src = fetchFromGitHub {
+    owner = "Snaipe";
+    repo = "libcsptr";
+    rev = "82d3b1beafe7ed9f13f75e0d3367c60205e10f27";
+    sha256 = "0i1498h2i6zq3fn3zf3iw7glv6brn597165hnibgwccqa8sh3ich";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  meta = {
+    homepage = "https://github.com/Snaipe/libcsptr";
+    description = "This project is an attempt to bring smart pointer constructs to the (GNU) C programming language";
+    license = stdenv.lib.licenses.mit;
+    maintainers = [ ];
+    platforms = stdenv.lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index db2578526280..de111ee04b7e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9013,6 +9013,8 @@ with pkgs;
 
   cryptominisat = callPackage ../applications/science/logic/cryptominisat { };
 
+  csptr = callPackage ../development/libraries/csptr { };
+
   curlcpp = callPackage ../development/libraries/curlcpp { };
 
   cutee = callPackage ../development/libraries/cutee { };
