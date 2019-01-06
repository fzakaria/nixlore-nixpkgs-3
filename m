From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Update pkgs/development/ruby-modules/gem/default.nix
Date: Sun, 06 Jan 2019 23:07:31 +0000
Message-ID: <53525.patch.386454e9228c@nixpkgs.nixlore.dev>
In-Reply-To: <53525@nixpkgs.nixlore.dev>
References: <53525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53525/commits/386454e9228cc2218b03b981f851cef05ef0ff5b
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Useful comments

Co-Authored-By: nyarly <nyarly@users.noreply.github.com>
---
 pkgs/development/ruby-modules/gem/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/ruby-modules/gem/default.nix b/pkgs/development/ruby-modules/gem/default.nix
index d2c066720bd2..365e7067a404 100644
--- a/pkgs/development/ruby-modules/gem/default.nix
+++ b/pkgs/development/ruby-modules/gem/default.nix
@@ -145,6 +145,7 @@ stdenv.mkDerivation ((builtins.removeAttrs attrs ["source"]) // {
     elif [[ "$type" == "git" ]]; then
       git init
       rm -rf .git/logs/ .git/hooks/ .git/index .git/FETCH_HEAD .git/ORIG_HEAD .git/refs/remotes/origin/HEAD .git/config
+      # support `git ls-files`
       git add .
     fi
 
