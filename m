From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/build-support/docker/default.nix
Date: Tue, 17 Dec 2019 06:07:50 +0000
Message-ID: <75810.patch.8b04b2b6281b@nixpkgs.nixlore.dev>
In-Reply-To: <75810@nixpkgs.nixlore.dev>
References: <75810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75810/commits/8b04b2b6281bb21b590fcad524bb1b14c1470b57
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: zimbatm <zimbatm@zimbatm.com>
---
 pkgs/build-support/docker/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index 6f36dd424297..8af1cae36027 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -697,7 +697,7 @@ rec {
         passthru.layer = layer;
         passthru.raw = result_raw;
         passthru.contentsList = let
-          contentsList = if builtins.isList contents then contents else [ contents ];
+          contentsList = lib.toList contents;
           reg = if fromImage == null then [] else fromImage.contentsList;
         in
           contentsList ++ reg;
