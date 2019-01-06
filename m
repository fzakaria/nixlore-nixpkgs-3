From: "Judson" <nyarly@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Removing debugging cruft
Date: Sun, 06 Jan 2019 23:07:28 +0000
Message-ID: <53525.patch.031e4ca8ca4d@nixpkgs.nixlore.dev>
In-Reply-To: <53525@nixpkgs.nixlore.dev>
References: <53525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53525/commits/031e4ca8ca4d86022a1f8b7be363c0722ddff548
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ruby-modules/gem/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/ruby-modules/gem/default.nix b/pkgs/development/ruby-modules/gem/default.nix
index 60a519e40ea8..30b107f86616 100644
--- a/pkgs/development/ruby-modules/gem/default.nix
+++ b/pkgs/development/ruby-modules/gem/default.nix
@@ -143,7 +143,6 @@ stdenv.mkDerivation ((builtins.removeAttrs attrs ["source"]) // {
 
       echo "gem package built: $gempkg"
     elif [[ "$type" == "git" ]]; then
-      ls .git | head -n 10
       git init
       git config user.email nixbld@localhost.none
       git config user.name Nix
