From: "seeker" <gmx472@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aggregateModules: include certificates for modules overriding in-tree drivers
Date: Tue, 15 Dec 2026 14:04:55 +0000
Message-ID: <602787.patch.de0adb1e3830@nixpkgs.nixlore.dev>
In-Reply-To: <602787@nixpkgs.nixlore.dev>
References: <602787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602787/commits/de0adb1e3830f95d038cb8ebeb0b6464a1c4fddc
X-GitHub-Login: Seeker0472
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Link: https://github.com/NixOS/nixpkgs/issues/585798
Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/os-specific/linux/kmod/aggregator.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kmod/aggregator.nix b/pkgs/os-specific/linux/kmod/aggregator.nix
index c32e4177e581..df6039df07a9 100644
--- a/pkgs/os-specific/linux/kmod/aggregator.nix
+++ b/pkgs/os-specific/linux/kmod/aggregator.nix
@@ -45,8 +45,13 @@ buildEnv {
         # Merge the single‐module certificates for external modules.
         cp --no-preserve=mode,ownership --remove-destination \
           -- "$(readlink -f modules.cer)" modules.cer
-        sed "1,$(wc -l < modules.order)d; s/\.ko.*/.ko.cer/" modules.dep \
-            | xargs -d'\n' cat >> modules.cer
+        # depmod omits shadowed in-tree modules. Counting lines in modules.order
+        # would skip certificates for some of their replacements.
+        awk '
+          FILENAME == "modules.order" { inTree[$0] = 1; next }
+          { sub(/\.ko.*/, ".ko") }
+          !($0 in inTree) { print $0 ".cer" }
+        ' modules.order modules.dep | xargs -r -d'\n' cat >> modules.cer
     fi
   '';
 }
