From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 63/81] nix-doc-tools: docs-build shows a useful error message
Date: Tue, 03 Sep 2019 17:42:50 +0000
Message-ID: <68020.patch.7735bac10260@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/7735bac102607d10c6bb343acbd8d54c90467184
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/nix-doc-tools/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/tools/misc/nix-doc-tools/default.nix b/pkgs/tools/misc/nix-doc-tools/default.nix
index 9197da81fef8..036f667f41e5 100644
--- a/pkgs/tools/misc/nix-doc-tools/default.nix
+++ b/pkgs/tools/misc/nix-doc-tools/default.nix
@@ -111,6 +111,12 @@ let
     trap finish EXIT
 
     input="${root-file-name}"
+
+    if (( $# < 1 )); then
+      echo "Usage: docs-build <output>"
+      exit 2
+    fi
+
     output="$1"
 
     if [ ! -d ./generated ]; then
