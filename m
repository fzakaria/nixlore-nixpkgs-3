From: "Benjamin Hipple" <bhipple@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dockerTools.examples.nix: fix documentation example
Date: Sat, 27 Oct 2018 13:01:25 +0000
Message-ID: <49255.patch.882587732f47@nixpkgs.nixlore.dev>
In-Reply-To: <49255@nixpkgs.nixlore.dev>
References: <49255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49255/commits/882587732f476d8930808fd9c20c413d30c67589
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The given example does not evaluate. This commit updates it to a command that works.
---
 pkgs/build-support/docker/examples.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/docker/examples.nix b/pkgs/build-support/docker/examples.nix
index 003e7429a81b..362dfcbcf3db 100644
--- a/pkgs/build-support/docker/examples.nix
+++ b/pkgs/build-support/docker/examples.nix
@@ -105,7 +105,8 @@ rec {
   };
 
   # 6. nix example to play with the container nix store
-  # docker run -it --rm nix nix-store -qR $(nix-build '<nixpkgs>' -A nix)
+  # docker load < $(nix-build '<nixpkgs>' -A dockerTools.examples.nix)
+  # docker run -it --rm nix /bin/bash
   nix = buildImageWithNixDb {
     name = "nix";
     tag = "latest";
@@ -114,6 +115,7 @@ rec {
       # the image env variable NIX_PAGER.
       pkgs.coreutils
       pkgs.nix
+      pkgs.bash
     ];
     config = {
       Env = [ "NIX_PAGER=cat" ];
