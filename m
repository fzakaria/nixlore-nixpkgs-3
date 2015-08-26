From: "Boris Sukholitko" <boriss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] containers: fix interfaces option bugs
Date: Wed, 26 Aug 2015 19:15:03 +0000
Message-ID: <9461.patch.ae80c3e7bcf0@nixpkgs.nixlore.dev>
In-Reply-To: <9461@nixpkgs.nixlore.dev>
References: <9461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9461/commits/ae80c3e7bcf0110b4976eab3435838c7e55bfc9d
X-GitHub-Login: bosu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default should be [], no need to check it for INTERFACES
variable.
---
 nixos/modules/virtualisation/containers.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
index d819d99e09ca..59f486ff78b7 100644
--- a/nixos/modules/virtualisation/containers.nix
+++ b/nixos/modules/virtualisation/containers.nix
@@ -122,7 +122,7 @@ in
 
             interfaces = mkOption {
               type = types.listOf types.string;
-              default = null;
+              default = [];
               example = [ "eth1" "eth2" ];
               description = ''
                 The list of interfaces to be moved into the container.
@@ -344,9 +344,7 @@ in
                 LOCAL_ADDRESS=${cfg.localAddress}
               ''}
             ''}
-           ${optionalString (cfg.interfaces != null) ''
              INTERFACES="${toString cfg.interfaces}"
-           ''}
            ${optionalString cfg.autoStart ''
              AUTO_START=1
            ''}
