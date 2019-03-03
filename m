From: "Ruben Astudillo" <ruben.astud@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stepmania: 5.0.12 -> 5.1.0-b2
Date: Sun, 03 Mar 2019 05:18:09 +0000
Message-ID: <56765.patch.8bbe67158532@nixpkgs.nixlore.dev>
In-Reply-To: <56765@nixpkgs.nixlore.dev>
References: <56765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56765/commits/8bbe67158532d97fb5096839d8a1dd003280318c
X-GitHub-Login: RubenAstudillo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/stepmania/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/stepmania/default.nix b/pkgs/games/stepmania/default.nix
index 4f9406abd835..864888741660 100644
--- a/pkgs/games/stepmania/default.nix
+++ b/pkgs/games/stepmania/default.nix
@@ -5,13 +5,13 @@
 
 stdenv.mkDerivation rec {
   name = "stepmania-${version}";
-  version = "5.0.12";
+  version = "5.1.0-b2";
 
   src = fetchFromGitHub {
     owner = "stepmania";
     repo  = "stepmania";
     rev   = "v${version}";
-    sha256 = "0ig5pnw78j45b35kfr76phaqbac9b2f6wg3c63l6mf0nrq17wslz";
+    sha256 = "0a7y9l7xm510vgnpmj1is7p9m6d6yd0fcaxrjcickz295k5w3rdn";
   };
 
   nativeBuildInputs = [ cmake nasm ];
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
 
   postInstall = ''
     mkdir -p $out/bin
-    ln -s $out/stepmania-5.0/stepmania $out/bin/stepmania
+    ln -s $out/stepmania-5.1/stepmania $out/bin/stepmania
   '';
 
   enableParallelBuilding = true;
