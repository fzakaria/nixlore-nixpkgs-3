From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/24] mdevctl: fix build with rust 1.100
Date: Wed, 30 Dec 2026 13:22:52 +0000
Message-ID: <609424.patch.080679afc394@nixpkgs.nixlore.dev>
In-Reply-To: <609424@nixpkgs.nixlore.dev>
References: <609424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609424/commits/080679afc39496fd1c11ed52206b868ef56d40b0
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/md/mdevctl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/md/mdevctl/package.nix b/pkgs/by-name/md/mdevctl/package.nix
index 2ab57c55cbb0..75bcadee47c1 100644
--- a/pkgs/by-name/md/mdevctl/package.nix
+++ b/pkgs/by-name/md/mdevctl/package.nix
@@ -36,10 +36,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
     install -Dm444 60-mdevctl.rules -t $out/lib/udev/rules.d
 
-    installManPage $releaseDir/build/mdevctl-*/out/mdevctl.8
+    installManPage $releaseDir/build/mdevctl/*/out/mdevctl.8
     ln -s mdevctl.8 $out/share/man/man8/lsmdev.8
 
-    installShellCompletion $releaseDir/build/mdevctl-*/out/{lsmdev,mdevctl}.bash
+    installShellCompletion $releaseDir/build/mdevctl/*/out/{lsmdev,mdevctl}.bash
   '';
 
   meta = {
