From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/32] orpie: enable structuredAttrs, modernize
Date: Sat, 19 Dec 2026 22:52:43 +0000
Message-ID: <604836.patch.6c8d432a4987@nixpkgs.nixlore.dev>
In-Reply-To: <604836@nixpkgs.nixlore.dev>
References: <604836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604836/commits/6c8d432a498716fad2b9d59095c73d7ee8095f10
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219225243.sEJCXjGNDp9NdFjBVehrSaXGRIUpl-O9BhLXU2i9XVw@z>

---
 pkgs/applications/misc/orpie/default.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/misc/orpie/default.nix b/pkgs/applications/misc/orpie/default.nix
index 8c99c0830ca0..3daa7ffc3d35 100644
--- a/pkgs/applications/misc/orpie/default.nix
+++ b/pkgs/applications/misc/orpie/default.nix
@@ -4,21 +4,21 @@
   ocamlPackages,
 }:
 
-ocamlPackages.buildDunePackage rec {
+ocamlPackages.buildDunePackage (finalAttrs: {
   pname = "orpie";
   version = "1.6.1";
 
   src = fetchFromGitHub {
     owner = "pelzlpj";
     repo = "orpie";
-    tag = "release-${version}";
-    sha256 = "sha256-LwhH2BO4p8Y8CB2pNkl2heIR7yh42erdTcDsxgy1ouc=";
+    tag = "release-${finalAttrs.version}";
+    hash = "sha256-LwhH2BO4p8Y8CB2pNkl2heIR7yh42erdTcDsxgy1ouc=";
   };
 
   patches = [ ./prefix.patch ];
 
   preConfigure = ''
-    substituteInPlace src/orpie/install.ml.in --replace '@prefix@' $out
+    substituteInPlace src/orpie/install.ml.in --replace-fail '@prefix@' $out
   '';
 
   nativeBuildInputs = [ ocamlPackages.camlp5 ];
@@ -28,10 +28,12 @@ ocamlPackages.buildDunePackage rec {
     gsl
   ];
 
+  __structuredAttrs = true;
+
   meta = {
-    inherit (src.meta) homepage;
+    inherit (finalAttrs.src.meta) homepage;
     description = "Curses-based RPN calculator";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ obadz ];
   };
-}
+})
