From: "Zhenya Vinogradov" <zhenyavinogradov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fixup! python3Packages.pyln-client: init at 0.8.0
Date: Tue, 05 May 2020 05:32:35 +0000
Message-ID: <86882.patch.2f510d224da4@nixpkgs.nixlore.dev>
In-Reply-To: <86882@nixpkgs.nixlore.dev>
References: <86882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86882/commits/2f510d224da4d026eb58de6cb3cb3fb823bb4597
X-GitHub-Login: zhenyavinogradov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyln-client/default.nix | 2 +-
 pkgs/top-level/python-packages.nix                      | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyln-client/default.nix b/pkgs/development/python-modules/pyln-client/default.nix
index cf3c1303e521..2ed044727948 100644
--- a/pkgs/development/python-modules/pyln-client/default.nix
+++ b/pkgs/development/python-modules/pyln-client/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Client library for lightningd";
-    homepage = https://github.com/ElementsProject/lightning;
+    homepage = "https://github.com/ElementsProject/lightning";
     license = licenses.mit;
     maintainers = with maintainers; [ zhenyavinogradov ];
   };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 743cb2162dd1..1750e626836d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1230,6 +1230,8 @@ in {
     inherit (pkgs) libusb1;
   };
 
+  pyln-client = callPackage ../development/python-modules/pyln-client { };
+
   pymatgen = callPackage ../development/python-modules/pymatgen { };
 
   pymatgen-lammps = callPackage ../development/python-modules/pymatgen-lammps { };
@@ -7328,8 +7330,6 @@ in {
 
   rxv     = callPackage ../development/python-modules/rxv     { };
 
-  pyln-client = callPackage ../development/python-modules/pyln-client { };
-
 });
 
 in fix' (extends overrides packages)
