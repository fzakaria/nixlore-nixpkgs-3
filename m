From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atproto-goat: 0.2.10 -> 0.2.11
Date: Sat, 26 Dec 2026 21:25:54 +0000
Message-ID: <607774.patch.bfdbe9376d43@nixpkgs.nixlore.dev>
In-Reply-To: <607774@nixpkgs.nixlore.dev>
References: <607774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607774/commits/bfdbe9376d430f8395d41ddc316a4cfbd1e65206
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226212554.z1vzzjU9mhCh4_QXsrGG4ShQNuDKYEU_n0vk2KWCjKk@z>

---
 pkgs/by-name/at/atproto-goat/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/at/atproto-goat/package.nix b/pkgs/by-name/at/atproto-goat/package.nix
index 430b2ce5ff0c..578d141227bf 100644
--- a/pkgs/by-name/at/atproto-goat/package.nix
+++ b/pkgs/by-name/at/atproto-goat/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "atproto-goat";
-  version = "0.2.10";
+  version = "0.2.11";
 
   src = fetchFromGitHub {
     owner = "bluesky-social";
     repo = "goat";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ImyuuUEI6MLLXgXcgJKuVXZCQZmL1Nwf/R+fRt+D7G4=";
+    hash = "sha256-AtYKxW2FVtYEKuDozQ702rOE2IhabdAg4LBpyff1H0k=";
   };
 
   postPatch = ''
@@ -22,7 +22,7 @@ buildGoModule (finalAttrs: {
       --replace-fail '"github.com/earthboundkid/versioninfo/v2"' ""
   '';
 
-  vendorHash = "sha256-/t+AdUEAEB+ts24bpB5tw3knFd1rCTjgiyL47V9FHGM=";
+  vendorHash = "sha256-nRO1ZGGhK+prK8xGtZ9TGI7sjmW/GZFZGNQL7cSFMa0=";
 
   passthru.updateScript = nix-update-script { };
 
