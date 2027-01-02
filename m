From: "vicgeentor" <git@vicgeentor.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fosrl-pangolin: fix hardcoded dataDir
Date: Sat, 02 Jan 2027 15:50:25 +0000
Message-ID: <610663.patch.dce0b9763560@nixpkgs.nixlore.dev>
In-Reply-To: <610663@nixpkgs.nixlore.dev>
References: <610663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610663/commits/dce0b9763560700fff09c043e02dcacc8aa5f3c9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7d761aaa0c07657dfd50af113e7b1a7a25c4ccb7)
---
 nixos/modules/services/networking/pangolin.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
index c0f905c19342..dc910a680c8e 100644
--- a/nixos/modules/services/networking/pangolin.nix
+++ b/nixos/modules/services/networking/pangolin.nix
@@ -23,12 +23,12 @@ let
     # will not work if the interface is renamed
     # https://github.com/fosrl/newt/issues/37#issuecomment-3193385911
     text = ''
-      if [ ! -f /var/lib/pangolin/config/wg0 ]; then
+      if [ ! -f ${cfg.dataDir}/config/wg0 ]; then
           until ip l d wg0
           do
             sleep 2
           done
-          touch /var/lib/pangolin/config/wg0
+          touch ${cfg.dataDir}/config/wg0
           systemctl restart gerbil --no-block
       fi
     '';
