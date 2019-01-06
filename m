From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Update pkgs/development/ruby-modules/gem/default.nix
Date: Sun, 06 Jan 2019 23:07:32 +0000
Message-ID: <53525.patch.7ff096698dd3@nixpkgs.nixlore.dev>
In-Reply-To: <53525@nixpkgs.nixlore.dev>
References: <53525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53525/commits/7ff096698dd3d77d909c4a6fc206caef62312ede
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Comments are useful

Co-Authored-By: nyarly <nyarly@users.noreply.github.com>
---
 pkgs/development/ruby-modules/gem/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/ruby-modules/gem/default.nix b/pkgs/development/ruby-modules/gem/default.nix
index 365e7067a404..c881d4eb4744 100644
--- a/pkgs/development/ruby-modules/gem/default.nix
+++ b/pkgs/development/ruby-modules/gem/default.nix
@@ -144,6 +144,7 @@ stdenv.mkDerivation ((builtins.removeAttrs attrs ["source"]) // {
       echo "gem package built: $gempkg"
     elif [[ "$type" == "git" ]]; then
       git init
+      # remove variations to improve the likelihood of a bit-reproducible output
       rm -rf .git/logs/ .git/hooks/ .git/index .git/FETCH_HEAD .git/ORIG_HEAD .git/refs/remotes/origin/HEAD .git/config
       # support `git ls-files`
       git add .
