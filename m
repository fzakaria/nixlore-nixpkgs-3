From: "mimadrid" <mimadrid@ucm.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Use dots in version for reducing duplication
Date: Tue, 07 Jun 2016 21:20:20 +0000
Message-ID: <16055.patch.d57fbf3ee07d@nixpkgs.nixlore.dev>
In-Reply-To: <16055@nixpkgs.nixlore.dev>
References: <16055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16055/commits/d57fbf3ee07d21dc2eeaf77f8b00c90164293db5
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/weka/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/math/weka/default.nix b/pkgs/applications/science/math/weka/default.nix
index c857b1ed2e1b..dc3c98fce723 100644
--- a/pkgs/applications/science/math/weka/default.nix
+++ b/pkgs/applications/science/math/weka/default.nix
@@ -2,10 +2,10 @@
 
 stdenv.mkDerivation rec {
   name = "weka-${version}";
-  version = "3-8-0";
+  version = "3.8.0";
 
   src = fetchurl {
-    url = "mirror://sourceforge/weka/${name}.zip";
+    url = "mirror://sourceforge/weka/${stdenv.lib.replaceChars ["."]["-"] name}.zip";
     sha256 = "2586298688059a025e2810b1ffc73f4fb3cf81ebf2183d8d19b0763d33857f61";
   };
 
