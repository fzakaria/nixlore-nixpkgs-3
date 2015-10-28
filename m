From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_vobject:_0.8.1c_=E2=86=92_0.8.1d?=
Date: Wed, 28 Oct 2015 05:27:14 +0000
Message-ID: <10662.patch.979eba401048@nixpkgs.nixlore.dev>
In-Reply-To: <10662@nixpkgs.nixlore.dev>
References: <10662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10662/commits/979eba4010482fabcd2c5c5353620df7d2c0977e
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b62a6d4552bd..44abefb8d609 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11086,12 +11086,14 @@ let
   };
 
   vobject = buildPythonPackage rec {
-    version = "0.8.1c";
+    version = "0.8.1d";
     name = "vobject-${version}";
 
-    src = pkgs.fetchurl {
-      url = "https://pypi.python.org/packages/source/v/vobject/vobject-${version}.tar.gz";
-      sha256 = "1xanqn7rn96841s3lim5lnx5743gc4kyfg4ggj1ys5r0gw8i6har";
+    src = pkgs.fetchFromGitHub {
+      owner = "adieu";
+      repo = "vobject";
+      sha256 = "04fz8g9i9pvrksbpzmp2ci8z34gwjdr7j0f0cxr60v5sdv6v88l9";
+      rev = "ef870dfbb7642756d6b691ebf9f52285ec9e504f";
     };
 
     disabled = isPy3k || isPyPy;
@@ -11100,7 +11102,7 @@ let
 
     meta = {
       description = "Module for reading vCard and vCalendar files";
-      homepage = http://vobject.skyhouseconsulting.com/;
+      homepage = https://github.com/adieu/vobject/;
       license = licenses.asl20;
       maintainers = with maintainers; [ DamienCassou ];
     };
