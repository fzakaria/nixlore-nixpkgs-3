From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lua-packages.nix:remove unused 'overrides' setting
Date: Thu, 07 Mar 2019 08:07:14 +0000
Message-ID: <57010.patch.64801cc1533a@nixpkgs.nixlore.dev>
In-Reply-To: <57010@nixpkgs.nixlore.dev>
References: <57010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57010/commits/64801cc1533a2429c9fc3e34782c0f5d54a6693a
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was leftover from early implementations.
The overrides are passed via packageOverrides in lua-modules/default.nix
---
 pkgs/top-level/lua-packages.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
index 2899e91ceb63..9aa08b161158 100644
--- a/pkgs/top-level/lua-packages.nix
+++ b/pkgs/top-level/lua-packages.nix
@@ -12,7 +12,6 @@
 , fetchFromGitHub, libmpack, which, fetchpatch, writeText
 , pkgs
 , fetchgit
-, overrides ? (self: super: {})
 , lib
 }:
 
@@ -867,4 +866,4 @@ with self; {
   });
 
 });
-in (lib.extends overrides packages)
+in packages
