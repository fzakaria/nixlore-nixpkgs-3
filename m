From: "Christian Kauhaus" <kc@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] Fix parentheses error
Date: Tue, 26 Apr 2016 09:01:50 +0000
Message-ID: <14995.patch.69d0782771c7@nixpkgs.nixlore.dev>
In-Reply-To: <14995@nixpkgs.nixlore.dev>
References: <14995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14995/commits/69d0782771c7e2d827c36383397bda7c69a20b97
X-GitHub-Login: plumps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I *think* this one caused hydra jobs to fail: on real VMs we always have
ethsrv, but not in the test/build environment.
---
 nixos/modules/flyingcircus/platform/network.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/flyingcircus/platform/network.nix b/nixos/modules/flyingcircus/platform/network.nix
index 6e5ad1cba54a..e69efb790dfd 100644
--- a/nixos/modules/flyingcircus/platform/network.nix
+++ b/nixos/modules/flyingcircus/platform/network.nix
@@ -223,11 +223,11 @@ in
         addrs = map (elem: elem.ip) cfg.enc_addresses.srv;
         rules = lib.optionalString
           (lib.hasAttr "ethsrv" networking.interfaces)
-          lib.concatMapStrings (a: ''
+          (lib.concatMapStrings (a: ''
             ${iptables a} -A nixos-fw -i ethsrv -s ${fclib.stripNetmask a
               } -j nixos-fw-accept
             '')
-            addrs;
+            addrs);
       in "# Accept traffic within the same resource group.\n${rules}";
 
     # DHCP settings
