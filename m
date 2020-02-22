From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_lib/systems:_don=E2=80=99t_clobber_"system"_in_pars?= =?utf-8?q?ed_info?=
Date: Sat, 22 Feb 2020 19:16:15 +0000
Message-ID: <80820.patch.030e79d3d279@nixpkgs.nixlore.dev>
In-Reply-To: <80820@nixpkgs.nixlore.dev>
References: <80820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80820/commits/030e79d3d27909bfc3d6fe3afc44965c549f6a2b
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We want to make sure something like this gives correct results:

$ nix eval '(import ./. { crossSystem.system = "armv7l-unknown-linux-gnueabihf"; }).stdenv.hostPlatform.system'

Previously this gave:

"armv7l-unknown-linux-gnueabihf"

now it gives:

"armv7l-linux"
---
 lib/systems/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index 026117cc34fd..922a237733e0 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -123,7 +123,7 @@ rec {
         else throw "Don't know how to run ${final.config} executables.";
 
     } // mapAttrs (n: v: v final.parsed) inspect.predicates
-      // args;
+      // builtins.removeAttrs args ["system"];
   in assert final.useAndroidPrebuilt -> final.isAndroid;
      assert lib.foldl
        (pass: { assertion, message }:
