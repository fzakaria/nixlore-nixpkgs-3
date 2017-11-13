From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] sbt: No need for bc buildInput
Date: Mon, 13 Nov 2017 04:21:51 +0000
Message-ID: <31585.patch.3892fcebb291@nixpkgs.nixlore.dev>
In-Reply-To: <31585@nixpkgs.nixlore.dev>
References: <31585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31585/commits/3892fcebb291f638ff236862dd4d21bc03c1a29f
X-GitHub-Login: jascase901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 77fe3004804e7b649c784b717ab5695ad9ad5ca9)
---
 pkgs/development/tools/build-managers/sbt/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/sbt/default.nix b/pkgs/development/tools/build-managers/sbt/default.nix
index 134aa859091c..4dacfd0568ac 100644
--- a/pkgs/development/tools/build-managers/sbt/default.nix
+++ b/pkgs/development/tools/build-managers/sbt/default.nix
@@ -20,8 +20,6 @@ stdenv.mkDerivation rec {
       --replace "| bc)" "| ${bc}/bin/bc)"
   '';
 
-  buildInputs = [ bc ];
-
   installPhase = ''
     mkdir -p $out/share/sbt $out/bin
     cp -ra . $out/share/sbt
