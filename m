From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildLuarocksPackage: adjust the manifest path
Date: Fri, 08 Mar 2019 04:26:00 +0000
Message-ID: <57060.patch.16e3574e2903@nixpkgs.nixlore.dev>
In-Reply-To: <57060@nixpkgs.nixlore.dev>
References: <57060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57060/commits/16e3574e29039c28dea84caff88d5970fc1743b9
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the new luarocks 3.0.4 uses different paths for the manifests, hence creating new collisions.
---
 pkgs/development/interpreters/lua-5/build-lua-package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/lua-5/build-lua-package.nix b/pkgs/development/interpreters/lua-5/build-lua-package.nix
index b1175c2fa459..6b356831b3bb 100644
--- a/pkgs/development/interpreters/lua-5/build-lua-package.nix
+++ b/pkgs/development/interpreters/lua-5/build-lua-package.nix
@@ -165,7 +165,7 @@ builtins.removeAttrs attrs ["disabled" "checkInputs"] // {
     # to prevent collisions when creating environments
     # also added -f as it doesn't always exist
     # don't remove the whole directory as
-    rm -rf $out/lib/luarocks/rocks/manifest
+    rm -rf $out/lib/luarocks/rocks-${lua.luaversion}/manifest
 
     runHook postInstall
   '';
