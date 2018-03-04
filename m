From: "Eelco Dolstra" <edolstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] nixos-install: Fix --closure
Date: Sun, 04 Mar 2018 14:14:03 +0000
Message-ID: <36293.patch.6daad9b3c564@nixpkgs.nixlore.dev>
In-Reply-To: <36293@nixpkgs.nixlore.dev>
References: <36293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36293/commits/6daad9b3c564ada1900d7be4bf8b3888de1ec197
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/tools/nixos-install.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
index 222211df2789..4f1b234b0e0f 100644
--- a/nixos/modules/installer/tools/nixos-install.sh
+++ b/nixos/modules/installer/tools/nixos-install.sh
@@ -73,7 +73,7 @@ if [[ ${NIXOS_CONFIG:0:1} != / ]]; then
     exit 1
 fi
 
-if [ ! -e "$NIXOS_CONFIG" ] && [ -z "$closure" ]; then
+if [[ ! -e $NIXOS_CONFIG && -z $system ]]; then
     echo "configuration file $NIXOS_CONFIG doesn't exist"
     exit 1
 fi
