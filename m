From: "Judson" <nyarly@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Simpler git handling
Date: Sun, 06 Jan 2019 23:07:29 +0000
Message-ID: <53525.patch.fa22551b31a4@nixpkgs.nixlore.dev>
In-Reply-To: <53525@nixpkgs.nixlore.dev>
References: <53525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53525/commits/fa22551b31a4416cdca4ddba1d732b6b3daf524e
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ruby-modules/gem/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/ruby-modules/gem/default.nix b/pkgs/development/ruby-modules/gem/default.nix
index 30b107f86616..63998c208030 100644
--- a/pkgs/development/ruby-modules/gem/default.nix
+++ b/pkgs/development/ruby-modules/gem/default.nix
@@ -144,10 +144,8 @@ stdenv.mkDerivation ((builtins.removeAttrs attrs ["source"]) // {
       echo "gem package built: $gempkg"
     elif [[ "$type" == "git" ]]; then
       git init
-      git config user.email nixbld@localhost.none
-      git config user.name Nix
       git add .
-      git commit -m "Nixpkgs setup for rubygems" || true
+      rm -rf .git/logs/ .git/hooks/ .git/index .git/FETCH_HEAD .git/ORIG_HEAD .git/refs/remotes/origin/HEAD .git/config
     fi
 
     runHook postBuild
