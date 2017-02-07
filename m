From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] setuid-wrapper module: change the default suid rights
Date: Tue, 07 Feb 2017 20:03:14 +0000
Message-ID: <22532.patch.79645817f5ea@nixpkgs.nixlore.dev>
In-Reply-To: <22532@nixpkgs.nixlore.dev>
References: <22532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22532/commits/79645817f5eabdec9915acc643c28d0a2634631c
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use a sane default. Who wants a setuid to "nobody"

TODO: Big fat warning for breaking backward-compatibility
---
 nixos/modules/security/setuid-wrappers.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/security/setuid-wrappers.nix b/nixos/modules/security/setuid-wrappers.nix
index fe220c94313f..72efd3f14605 100644
--- a/nixos/modules/security/setuid-wrappers.nix
+++ b/nixos/modules/security/setuid-wrappers.nix
@@ -81,16 +81,16 @@ in
     system.activationScripts.setuid =
       let
         setuidPrograms =
-          (map (x: { program = x; owner = "root"; group = "root"; setuid = true; })
+          (map (x: { program = x; })
             config.security.setuidPrograms)
           ++ config.security.setuidOwners;
 
         makeSetuidWrapper =
           { program
           , source ? ""
-          , owner ? "nobody"
-          , group ? "nogroup"
-          , setuid ? false
+          , owner ? "root"
+          , group ? "root"
+          , setuid ? true
           , setgid ? false
           , permissions ? "u+rx,g+x,o+x"
           }:
