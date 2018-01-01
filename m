From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@higgsboson.tk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dirt: export PREFIX as makeFlags instead
Date: Mon, 01 Jan 2018 07:11:46 +0000
Message-ID: <33265.patch.eebcc66b913c@nixpkgs.nixlore.dev>
In-Reply-To: <33265@nixpkgs.nixlore.dev>
References: <33265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33265/commits/eebcc66b913cf8abe0050dc3154f97a1463ee3bc
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/dirt/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/dirt/default.nix b/pkgs/applications/audio/dirt/default.nix
index c50f85e96ae3..6d56f53bd16f 100644
--- a/pkgs/applications/audio/dirt/default.nix
+++ b/pkgs/applications/audio/dirt/default.nix
@@ -13,9 +13,7 @@ stdenv.mkDerivation rec {
   postPatch = ''
     sed -i "s|./samples|$out/share/dirt/samples|" dirt.c
   '';
-  configurePhase = ''
-    export PREFIX=$out
-  '';
+  makeFlags = ["PREFIX=$(out)"];
   postInstall = ''
     mkdir -p $out/share/dirt/
     cp -r samples $out/share/dirt/
