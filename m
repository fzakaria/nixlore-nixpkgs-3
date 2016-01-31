From: "Arnold Krille" <arnold@arnoldarts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] Cleanup the vb-* devices too.
Date: Sun, 31 Jan 2016 21:26:48 +0000
Message-ID: <12736.patch.b65e5341077c@nixpkgs.nixlore.dev>
In-Reply-To: <12736@nixpkgs.nixlore.dev>
References: <12736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12736/commits/b65e5341077cfab51ef63f58680bd1d40ee9d7d8
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/containers.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
index 488e6529e275..043fa62b2532 100644
--- a/nixos/modules/virtualisation/containers.nix
+++ b/nixos/modules/virtualisation/containers.nix
@@ -119,6 +119,7 @@ in
                 Only one of hostAddress* or hostBridge can be given.
               '';
             };
+
             hostAddress = mkOption {
               type = types.nullOr types.string;
               default = null;
@@ -139,7 +140,6 @@ in
               '';
             };
 
-
             localAddress = mkOption {
               type = types.nullOr types.string;
               default = null;
@@ -241,6 +241,7 @@ in
 
             if [ "$PRIVATE_NETWORK" = 1 ]; then
               ip link del dev "ve-$INSTANCE" 2> /dev/null || true
+              ip link del dev "vb-$INSTANCE" 2> /dev/null || true
             fi
          '';
 
