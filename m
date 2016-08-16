From: "Svein Ove Aas" <sveina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] unifi: chown the data dir as well.
Date: Tue, 16 Aug 2016 20:02:33 +0000
Message-ID: <17782.patch.e3f0a09b6dfe@nixpkgs.nixlore.dev>
In-Reply-To: <17782@nixpkgs.nixlore.dev>
References: <17782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17782/commits/e3f0a09b6dfee8477eccedeb2994643b5852897f
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It needs to be writeable.
---
 nixos/modules/services/networking/unifi.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/unifi.nix b/nixos/modules/services/networking/unifi.nix
index cb5a88e67aae..e1f4755321f6 100644
--- a/nixos/modules/services/networking/unifi.nix
+++ b/nixos/modules/services/networking/unifi.nix
@@ -79,9 +79,9 @@ in
       environment.LD_LIBRARY_PATH = with pkgs.stdenv; "${cc.cc.lib}/lib";
 
       preStart = ''
-        # Ensure privacy of state
-        chown unifi "${stateDir}"
-        chmod 0700 "${stateDir}"
+        # Ensure privacy of state and data.
+        chown unifi "${stateDir}" "${dataDir}"
+        chmod 0700 "${stateDir}" "${dataDir}"
 
         # Create the volatile webapps
         rm -rf "${stateDir}/webapps"
