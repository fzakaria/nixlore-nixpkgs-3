From: "Eelco Dolstra" <edolstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nix-daemon.nix: Use 'nix ping-store' to initialize directories
Date: Wed, 09 Oct 2019 18:20:57 +0000
Message-ID: <70874.patch.27d2857a9927@nixpkgs.nixlore.dev>
In-Reply-To: <70874@nixpkgs.nixlore.dev>
References: <70874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70874/commits/27d2857a9927aa197b9679b9a2dcf59b97c06907
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/nix-daemon.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
index f78dd532eb80..92065fb7fa22 100644
--- a/nixos/modules/services/misc/nix-daemon.nix
+++ b/nixos/modules/services/misc/nix-daemon.nix
@@ -445,7 +445,8 @@ in
 
     system.activationScripts.nix = stringAfter [ "etc" "users" ]
       ''
-        install -m 0755 -d /nix/var/nix/{gcroots,profiles}/per-user
+        # Create directories in /nix.
+        ${nix}/bin/nix ping-store
 
         # Subscribe the root user to the NixOS channel by default.
         if [ ! -e "/root/.nix-channels" ]; then
