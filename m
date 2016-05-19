From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pythonPackages.parsimonious: 0.6.0 -> 0.6.2
Date: Thu, 19 May 2016 21:36:37 +0000
Message-ID: <15563.patch.0ccd178bdf2e@nixpkgs.nixlore.dev>
In-Reply-To: <15563@nixpkgs.nixlore.dev>
References: <15563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15563/commits/0ccd178bdf2e581c4f0c01f9b4326c2fa314e1e5
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c238039d8df4..a0bb64c6918f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -25867,11 +25867,12 @@ in modules // {
   };
 
   parsimonious = buildPythonPackage rec {
-    name = "parsimonious-0.6.0";
+    version = "0.6.2";
+    name = "parsimonious-${version}";
     disabled = ! isPy27;
     src = pkgs.fetchurl {
-      url = "https://github.com/erikrose/parsimonious/archive/0.6.tar.gz";
-      sha256 = "7ad992448b69a3f3d943bac0be132bced3f13937c8ca150ba2fd1d7b6534f846";
+      url = "https://github.com/erikrose/parsimonious/archive/${version}.tar.gz";
+      sha256 = "133vn0nrg2xxap7g6akv78433ga3i5bpfz6r11bbyz8xi8m2k3rm";
     };
 
     propagatedBuildInputs = with self; [ nose ];
