From: "ivann" <ivann@0xf.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nodePackages: remove duplicate trailing path
Date: Fri, 28 Feb 2020 08:15:05 +0000
Message-ID: <81275.patch.16cd7627cdb5@nixpkgs.nixlore.dev>
In-Reply-To: <81275@nixpkgs.nixlore.dev>
References: <81275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81275/commits/16cd7627cdb55ed7b4477f48d393fd30a38b9978
X-GitHub-Login: iv-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

$NODE_NIXPKGS_PATH already points to /pkgs/development/node-packages,
appending it again makes the path erroneous.
---
 pkgs/development/node-packages/generate.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/node-packages/generate.sh b/pkgs/development/node-packages/generate.sh
index 3b1626f9afb3..195be7c93fdb 100755
--- a/pkgs/development/node-packages/generate.sh
+++ b/pkgs/development/node-packages/generate.sh
@@ -2,7 +2,7 @@
 #! nix-shell shell-generate.nix -i bash
 set -eu -o pipefail
 
-cd "$NODE_NIXPKGS_PATH/pkgs/development/node-packages"
+cd "$NODE_NIXPKGS_PATH"
 rm -f ./node-env.nix
 for version in 10 12 13; do
     tmpdir=$(mktemp -d)
