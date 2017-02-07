From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] setuid-wrappers module: establish a drv.setuid convention
Date: Tue, 07 Feb 2017 20:03:15 +0000
Message-ID: <22532.patch.87c1cefaabb4@nixpkgs.nixlore.dev>
In-Reply-To: <22532@nixpkgs.nixlore.dev>
References: <22532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22532/commits/87c1cefaabb48f82d49eebbecb9fb7d5f54a6409
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Automatically install the setuid wrappers for all
environent.systemPackages that expose the "setuid" attribute.

That "setuid" attribute must be a list of programs that need to be
wrapped with the following attrset:

    { program
    , source ? ""
    , owner ? "root"
    , group ? "root"
    , setuid ? true
    , setgid ? false
    , permissions ? "u+rx,g+x,o+x"
    }
---
 nixos/modules/security/setuid-wrappers.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/security/setuid-wrappers.nix b/nixos/modules/security/setuid-wrappers.nix
index 72efd3f14605..d6658e4f83fa 100644
--- a/nixos/modules/security/setuid-wrappers.nix
+++ b/nixos/modules/security/setuid-wrappers.nix
@@ -80,10 +80,12 @@ in
 
     system.activationScripts.setuid =
       let
+        setuidPackages = flatten (p: p.setuid or []) environment.systemPackages;
         setuidPrograms =
           (map (x: { program = x; })
             config.security.setuidPrograms)
-          ++ config.security.setuidOwners;
+          ++ config.security.setuidOwners
+          ++ setuidPackages;
 
         makeSetuidWrapper =
           { program
