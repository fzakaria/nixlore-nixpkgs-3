From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pythonPackages.cairosvg: 1.0.18 -> 2.0.1
Date: Wed, 22 Feb 2017 13:33:17 +0000
Message-ID: <23077.patch.aff3934021b2@nixpkgs.nixlore.dev>
In-Reply-To: <23077@nixpkgs.nixlore.dev>
References: <23077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23077/commits/aff3934021b2db20af80d1c785806ed01e061a10
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ed81829e2288..5dbf2d08ecd6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3415,15 +3415,18 @@ in {
 
 
   cairosvg = buildPythonPackage rec {
-    version = "1.0.18";
+    version = "2.0.1";
     name = "cairosvg-${version}";
 
     src = pkgs.fetchurl {
       url = "mirror://pypi/C/CairoSVG/CairoSVG-${version}.tar.gz";
-      sha256 = "01lpm38qp7xlnv8jv7qg48j44p5088dwfsrcllgs5fz355lrfds1";
+      sha256 = "99dc87de582f644f1f99f84d8f013ba79cc3c76e46cb74fd2b36ec7d6bc5c59d";
     };
 
-    propagatedBuildInputs = with self; [ cairocffi ];
+    # No tests.
+    doCheck = false;
+
+    propagatedBuildInputs = with self; [ cairocffi cssselect lxml pillow tinycss ];
 
     meta = {
       homepage = https://cairosvg.org;
