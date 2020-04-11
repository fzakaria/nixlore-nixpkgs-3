From: "Junji Hashimoto" <junji.hashimoto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Update comment of makeDynamicLinks
Date: Sat, 11 Apr 2020 11:40:00 +0000
Message-ID: <84985.patch.e78bfb53f36f@nixpkgs.nixlore.dev>
In-Reply-To: <84985@nixpkgs.nixlore.dev>
References: <84985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84985/commits/e78bfb53f36f94077e4911266470175fed0a8c9a
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/generic-builder.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 49946ace1484..162d3bd4f844 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -399,8 +399,10 @@ stdenv.mkDerivation ({
               # link already exists! but maybe that's OK
               if [ ! -L "$linkPath" ] || [ "$(readlink -f "$linkPath")" != "$(readlink -f "$lib")" ]; then
                 echo >&2 "error: failed to create symbolic link $linkPath: file exists"
-                echo >&2 "       source file: $lib : $(readlink -f "$lib")"
-                echo >&2 "       destination link: $linkPath : $(readlink -f "$linkPath")"
+                echo >&2 "       source link: $lib"
+                echo >&2 "       source following link recursively: $(readlink -f "$lib")"
+                echo >&2 "       existing link: $linkPath"
+                echo >&2 "       existing following link recursively: $(readlink -f "$linkPath")"
                 exit 1
               fi
             else
