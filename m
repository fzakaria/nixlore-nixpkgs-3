From: "Jack Kelly" <jack.kelly@data61.csiro.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dockerTools.pullImage: correct default arch
Date: Wed, 19 Sep 2018 06:17:45 +0000
Message-ID: <46880.patch.af5eab6ea6be@nixpkgs.nixlore.dev>
In-Reply-To: <46880@nixpkgs.nixlore.dev>
References: <46880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46880/commits/af5eab6ea6be8a5a263114e77ac5cad111647516
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/docker/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index bc79f9ff12fd..93b715659eb0 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -40,7 +40,7 @@ rec {
     , imageDigest
     , sha256
     , os ? "linux"
-    , arch ? "x86_64"
+    , arch ? "amd64"
       # This used to set a tag to the pulled image
     , finalImageTag ? "latest"
     , name ? fixName "docker-image-${imageName}-${finalImageTag}.tar"
