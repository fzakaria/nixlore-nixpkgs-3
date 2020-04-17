From: "Artur Cygan" <arczicygan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] echidna: init at 1.5.0
Date: Fri, 17 Apr 2020 11:17:58 +0000
Message-ID: <85439.patch.f1fd33b9172b@nixpkgs.nixlore.dev>
In-Reply-To: <85439@nixpkgs.nixlore.dev>
References: <85439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85439/commits/f1fd33b9172bb4992a0e60603a249df09f910e95
X-GitHub-Login: arcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix         |  6 ++++++
 pkgs/tools/security/echidna/default.nix | 17 +++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 3 files changed, 25 insertions(+)
 create mode 100644 pkgs/tools/security/echidna/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 373aa45d858f..70d00c667eff 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -661,6 +661,12 @@
     githubId = 3965744;
     name = "Arthur Lee";
   };
+  arturcygan = {
+    email = "arczicygan@gmail.com";
+    github = "arcz";
+    githubId = 4679721;
+    name = "Artur Cygan";
+  };
   artuuge = {
     email = "artuuge@gmail.com";
     github = "artuuge";
diff --git a/pkgs/tools/security/echidna/default.nix b/pkgs/tools/security/echidna/default.nix
new file mode 100644
index 000000000000..88f0e2e25ed8
--- /dev/null
+++ b/pkgs/tools/security/echidna/default.nix
@@ -0,0 +1,17 @@
+{ stdenv, pkgs }:
+let
+  src = pkgs.fetchFromGitHub {
+    owner  = "crytic";
+    repo   = "echidna";
+    rev    = "09155a7e845b6430bb2c0beb7a01cf602ceb554a";
+    sha256 = "13gpnj77849m1b24w02c2wl7xyyndw3kq3w5xprvap1bdzjlsmps";
+  };
+  drv = import "${src}" {};
+in drv // {
+  meta = with stdenv.lib; {
+    description = "Ethereum smart contract fuzzer";
+    homepage = "https://github.com/crytic/echidna";
+    license = licenses.agpl3;
+    maintainers = with maintainers; [ arturcygan ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ed35c8d7b963..da624dd6f571 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -892,6 +892,8 @@ in
 
   ecdsautils = callPackage ../tools/security/ecdsautils { };
 
+  echidna = callPackage ../tools/security/echidna { };
+
   sedutil = callPackage ../tools/security/sedutil { };
 
   elvish = callPackage ../shells/elvish { };
