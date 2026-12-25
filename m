From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reaction: fix build
Date: Fri, 25 Dec 2026 18:20:36 +0000
Message-ID: <607329.patch.32c0273fb0d3@nixpkgs.nixlore.dev>
In-Reply-To: <607329@nixpkgs.nixlore.dev>
References: <607329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607329/commits/32c0273fb0d3c01c8660f872495d1e1ec575752c
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/re/reaction/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/re/reaction/package.nix b/pkgs/by-name/re/reaction/package.nix
index ed1b61058f2d..16093ad30bff 100644
--- a/pkgs/by-name/re/reaction/package.nix
+++ b/pkgs/by-name/re/reaction/package.nix
@@ -52,11 +52,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   postInstall = ''
-    installManPage $releaseDir/reaction*.1
+    installManPage $releaseDir/build/reaction*.1
     installShellCompletion --cmd reaction \
-      --bash $releaseDir/reaction.bash \
-      --fish $releaseDir/reaction.fish \
-      --zsh $releaseDir/_reaction
+      --bash $releaseDir/build/reaction.bash \
+      --fish $releaseDir/build/reaction.fish \
+      --zsh $releaseDir/build/_reaction
     mkdir -p $out/share/examples
     install -Dm444 config/example* config/README.md $out/share/examples
   '';
