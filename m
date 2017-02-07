From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] setuid-wrappers: squashme
Date: Tue, 07 Feb 2017 20:03:19 +0000
Message-ID: <22532.patch.cfa41af4c02c@nixpkgs.nixlore.dev>
In-Reply-To: <22532@nixpkgs.nixlore.dev>
References: <22532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22532/commits/cfa41af4c02cd1c525a02cc633d86c8a6e2e1881
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Guarantees that the wrapper is going to use the package's binary and not
some other one with the same name.
---
 nixos/modules/security/setuid-wrappers.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/security/setuid-wrappers.nix b/nixos/modules/security/setuid-wrappers.nix
index d6658e4f83fa..878fbf21c63c 100644
--- a/nixos/modules/security/setuid-wrappers.nix
+++ b/nixos/modules/security/setuid-wrappers.nix
@@ -80,7 +80,8 @@ in
 
     system.activationScripts.setuid =
       let
-        setuidPackages = flatten (p: p.setuid or []) environment.systemPackages;
+        withSource = pkg: map (setuid: { source = "${pkg}/bin/${setuid.program}"; } // setuid) (pkg.setuid or []);
+        setuidPackages = concatMap withSource environment.systemPackages;
         setuidPrograms =
           (map (x: { program = x; })
             config.security.setuidPrograms)
