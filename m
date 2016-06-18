From: "Marius Bakke" <m.bakke@warwick.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pythonPackages.ds4drv: 0.5.0 -> 0.5.1
Date: Sat, 18 Jun 2016 17:06:15 +0000
Message-ID: <16313.patch.52f7630dd791@nixpkgs.nixlore.dev>
In-Reply-To: <16313@nixpkgs.nixlore.dev>
References: <16313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16313/commits/52f7630dd791e3a418876c90879646f6801a8b80
X-GitHub-Login: mbakke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7609662422f9..ebccf02fd678 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5664,10 +5664,14 @@ in modules // {
 
   ds4drv = buildPythonPackage rec {
     name = "ds4drv-${version}";
-    version = "0.5.0";
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/d/ds4drv/${name}.tar.gz";
-      sha256 = "0dq2z1z09zxa6rn3v94vwqaaz29jwiydkss8hbjglixf20krmw3b";
+    version = "0.5.1";
+
+    # PyPi only carries py3 wheel
+    src = pkgs.fetchFromGitHub {
+      owner = "chrippa";
+      repo = "ds4drv";
+      rev = "v${version}";
+      sha256 = "0vinpla0apizzykcyfis79mrm1i6fhns83nkzw85svypdhkx2g8v";
     };
 
     propagatedBuildInputs = with self; [ evdev pyudev ];
