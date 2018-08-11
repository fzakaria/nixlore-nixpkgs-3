From: "Bruno Chevalier" <bchevalier@nalys-group.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] boxfort: init at 0.0.1
Date: Sat, 11 Aug 2018 18:03:10 +0000
Message-ID: <44911.patch.2fa8d0363047@nixpkgs.nixlore.dev>
In-Reply-To: <44911@nixpkgs.nixlore.dev>
References: <44911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44911/commits/2fa8d0363047a55a2f5675d5d4c8aedae1706873
X-GitHub-Login: BrunoChevalier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Experimental library, not versioned, defaulted to 0.0.1
---
 .../development/libraries/boxfort/default.nix | 21 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/libraries/boxfort/default.nix

diff --git a/pkgs/development/libraries/boxfort/default.nix b/pkgs/development/libraries/boxfort/default.nix
new file mode 100644
index 000000000000..ca2833242d07
--- /dev/null
+++ b/pkgs/development/libraries/boxfort/default.nix
@@ -0,0 +1,21 @@
+{stdenv, fetchFromGitHub, cmake} :
+
+stdenv.mkDerivation {
+  name = "boxfort-0.0.1";
+  src = fetchFromGitHub {
+    owner = "diacritic";
+    repo = "BoxFort";
+    rev = "4bac60bf13a49eadb76f55343164cbe8199b8d66";
+    sha256 = "1y3iywqhplffrmmydplkc9641ndyp7x8wq9h7ap5083s6ff5nk1g";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  meta = {
+    homepage = "https://github.com/diacritic/BoxFort";
+    description = "A simple, cross-platform sandboxing C library powering Criterion";
+    license = stdenv.lib.licenses.mit;
+    maintainers = [ ];
+    platforms = stdenv.lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 98946ba44e29..db2578526280 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8871,6 +8871,8 @@ with pkgs;
   botan = callPackage ../development/libraries/botan { };
   botan2 = callPackage ../development/libraries/botan/2.0.nix { };
 
+  boxfort = callPackage ../development/libraries/boxfort { };
+
   box2d = callPackage ../development/libraries/box2d { };
 
   buddy = callPackage ../development/libraries/buddy { };
