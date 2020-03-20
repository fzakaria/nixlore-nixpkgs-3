From: "Cole Helbling" <cole.e.helbling@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] alacritty: improve robustness of installPhase
Date: Fri, 20 Mar 2020 07:22:56 +0000
Message-ID: <82982.patch.8b2abebb2364@nixpkgs.nixlore.dev>
In-Reply-To: <82982@nixpkgs.nixlore.dev>
References: <82982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82982/commits/8b2abebb236437262155d3eb0c0a80dbc8c6bf21
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/alacritty/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/alacritty/default.nix b/pkgs/applications/misc/alacritty/default.nix
index b6248b8f6f13..a4b35573fc72 100644
--- a/pkgs/applications/misc/alacritty/default.nix
+++ b/pkgs/applications/misc/alacritty/default.nix
@@ -95,7 +95,7 @@ rustPlatform.buildRustPackage rec {
   installPhase = ''
     runHook preInstall
 
-    install -D target/release/alacritty $out/bin/alacritty
+    install -D $releaseDir/alacritty $out/bin/alacritty
 
   '' + (
     if stdenv.isDarwin then ''
