From: "eihqnh" <eihqnh@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kmon: fix install phase
Date: Sat, 26 Dec 2026 14:01:39 +0000
Message-ID: <607648.patch.d47d6adee65b@nixpkgs.nixlore.dev>
In-Reply-To: <607648@nixpkgs.nixlore.dev>
References: <607648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607648/commits/d47d6adee65bed241280996ed9330816f5f4142b
X-GitHub-Login: eihqnh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/km/kmon/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/km/kmon/package.nix b/pkgs/by-name/km/kmon/package.nix
index 04a209b21920..e000437d1bfe 100644
--- a/pkgs/by-name/km/kmon/package.nix
+++ b/pkgs/by-name/km/kmon/package.nix
@@ -24,9 +24,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [ libxcb ];
 
   postInstall = ''
-    installManPage $releaseDir/../man/kmon.8
-    installShellCompletion $releaseDir/../completions/kmon.{bash,fish} \
-      --zsh $releaseDir/../completions/_kmon
+    installManPage $releaseDir/man/kmon.8
+    installShellCompletion $releaseDir/completions/kmon.{bash,fish} \
+      --zsh $releaseDir/completions/_kmon
+    install -Dm644 $releaseDir/completions/kmon.elv \
+      $out/share/elvish/lib/kmon.elv
   '';
 
   meta = {
