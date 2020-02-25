From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] build-lua-package: dont patchShebangs folder
Date: Tue, 25 Feb 2020 23:29:41 +0000
Message-ID: <81067.patch.7aee5b838b25@nixpkgs.nixlore.dev>
In-Reply-To: <81067@nixpkgs.nixlore.dev>
References: <81067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81067/commits/7aee5b838b25a353a453aa7db0560390dc8089cf
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It can be source of trouble for some read-only folders (libluv for
instance) and slow down install.
---
 pkgs/development/interpreters/lua-5/build-lua-package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/interpreters/lua-5/build-lua-package.nix b/pkgs/development/interpreters/lua-5/build-lua-package.nix
index be7aa5fc09d7..3b16ca68342b 100644
--- a/pkgs/development/interpreters/lua-5/build-lua-package.nix
+++ b/pkgs/development/interpreters/lua-5/build-lua-package.nix
@@ -199,8 +199,6 @@ builtins.removeAttrs attrs ["disabled" "checkInputs" "externalDeps"] // {
         LUAROCKS="$LUAROCKS --verbose"
     fi
 
-    patchShebangs .
-
     runHook postBuild
   '';
 
