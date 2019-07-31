From: "Changlin Li" <mail@changlinli.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] Remove custom buildPhase
Date: Wed, 31 Jul 2019 02:19:06 +0000
Message-ID: <65619.patch.07f896ea2ef6@nixpkgs.nixlore.dev>
In-Reply-To: <65619@nixpkgs.nixlore.dev>
References: <65619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65619/commits/07f896ea2ef68cc3457b1c503d1d220a9a6f53b4
X-GitHub-Login: changlinli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With preBuild hook custom buildPhase is unnecessary
---
 pkgs/applications/science/logic/ls4/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/applications/science/logic/ls4/default.nix b/pkgs/applications/science/logic/ls4/default.nix
index 31308456e76c..5eba66f18608 100644
--- a/pkgs/applications/science/logic/ls4/default.nix
+++ b/pkgs/applications/science/logic/ls4/default.nix
@@ -15,11 +15,6 @@ stdenv.mkDerivation rec {
   gcc -g -O3 -c aiger.c
   '';
 
-  buildPhase = ''
-  runHook preBuild
-  make
-  '';
-
   installPhase = ''
   install -D ls4 $out/bin/ls4
   '';
