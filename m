From: "Florian Paul Schmidt" <mista.tapas@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/17] use fetchFromGitHub
Date: Fri, 25 Sep 2015 09:37:26 +0000
Message-ID: <10052.patch.dac3bbedc914@nixpkgs.nixlore.dev>
In-Reply-To: <10052@nixpkgs.nixlore.dev>
References: <10052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10052/commits/dac3bbedc914db463aae214c9de586a2a70d6667
X-GitHub-Login: fps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/morphis/default.nix | 12 ++++++++----
 pkgs/top-level/all-packages.nix                  |  2 +-
 2 files changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/morphis/default.nix b/pkgs/applications/networking/morphis/default.nix
index 88f01cfa6eaa..3bba81d6b06e 100644
--- a/pkgs/applications/networking/morphis/default.nix
+++ b/pkgs/applications/networking/morphis/default.nix
@@ -1,13 +1,17 @@
-{ lib, pythonPackages, fetchurl }:
+{ lib, fetchFromGitHub, pythonPackages, fetchurl }:
 
 pythonPackages.buildPythonPackage rec {
   name = "morphis-${version}";
   version = "0.8";
   namePrefix = "";
 
-  src = fetchurl {
-    url = "https://morph.is/v${version}/morphis-${version}.tar.xz";
-    sha256 = "0a6diff0lipd2lds4ix7syvdag134alfidw7g4infg9l6fx54dl9";
+  enableParallelBuilding = true;
+
+  src = fetchFromGitHub {
+    owner = "fps";
+    repo = "morphis-mirror";
+    rev = "88259977d63492475cf28f0305ecaa508f4cefaa";
+    sha256 = "1vcx9qjbnnjvqmc3xwjvisc31wrs4hpcy27qd6icbdl6npls1vgd";
   };
 
   buildInputs = [ pythonPackages.pbr ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8f005f76626e..4e91d12c3eba 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2385,7 +2385,7 @@ let
   };
 
   morphis = callPackage ../applications/networking/morphis {
-    pythonPackages = python35Packages;
+    pythonPackages = python34Packages;
   };
 
   nsjail = callPackage ../tools/security/nsjail {};
