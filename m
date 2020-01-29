From: "Guillaume Maudoux" <layus.on@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sane module: make warning more explicit
Date: Wed, 29 Jan 2020 14:22:36 +0000
Message-ID: <78773.patch.4979541cadc8@nixpkgs.nixlore.dev>
In-Reply-To: <78773@nixpkgs.nixlore.dev>
References: <78773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78773/commits/4979541cadc8977c5e98b28ce245be5720422eb5
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/sane/config.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/sane/config.nix b/pkgs/applications/graphics/sane/config.nix
index e134391f58cc..2ef1e26f5ac6 100644
--- a/pkgs/applications/graphics/sane/config.nix
+++ b/pkgs/applications/graphics/sane/config.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation {
     function symlink () {
       local target=$1 linkname=$2
       if [ -e "$linkname" ]; then
-        echo "warning: conflict for $linkname. Overriding."
+        echo "warning: conflict for $linkname. Overriding $(readlink $linkname) with $target."
       fi
       ln -sfn "$target" "$linkname"
     }
