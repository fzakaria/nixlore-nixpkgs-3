From: "Jaka Kranjc" <smgl@lynxlynx.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-install.sh: added --root parameter
Date: Sun, 24 Aug 2014 13:58:02 +0000
Message-ID: <3758.patch.498b0173c79c@nixpkgs.nixlore.dev>
In-Reply-To: <3758@nixpkgs.nixlore.dev>
References: <3758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3758/commits/498b0173c79c637ca08541286c14c59e04c91c76
X-GitHub-Login: lynxlynxlynx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously:
- setting the mountpoint was only possible through an environment variable
- a discrepancy from nixos-generate-config, which has --root
---
 nixos/modules/installer/tools/nixos-install.sh | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
index a55eda1cb8fd..86952486ade0 100644
--- a/nixos/modules/installer/tools/nixos-install.sh
+++ b/nixos/modules/installer/tools/nixos-install.sh
@@ -30,6 +30,9 @@ while [ "$#" -gt 0 ]; do
             absolute_path=$(readlink -m $given_path)
             extraBuildFlags+=("$i" "/mnt$absolute_path")
             ;;
+        --root)
+            mountPoint="$1"; shift 1
+            ;;
         --show-trace)
             extraBuildFlags+=("$i")
             ;;
