From: "Guillaume Maudoux" <guillaume.maudoux@uclouvain.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] autoPatchelfHook: fix typo
Date: Wed, 14 Aug 2019 12:53:52 +0000
Message-ID: <66620.patch.254214ed0ff5@nixpkgs.nixlore.dev>
In-Reply-To: <66620@nixpkgs.nixlore.dev>
References: <66620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66620/commits/254214ed0ff51c4228272dc46a82a3cacffead8f
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/auto-patchelf.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.sh b/pkgs/build-support/setup-hooks/auto-patchelf.sh
index 9d846a8a0a2d..e7e79f46e8b4 100644
--- a/pkgs/build-support/setup-hooks/auto-patchelf.sh
+++ b/pkgs/build-support/setup-hooks/auto-patchelf.sh
@@ -114,7 +114,7 @@ patchElfInterpreter() {
     )
 
     echo "searching an '$(getSoArch "$toPatch")' interpreter for $toPatch" >&2
-    for f in "${paths[@]}"; do
+    for f in "${linkers[@]}"; do
         [ -f "$f" -a -r "$f" ] || continue
         local interpreter=$(< "$f")
 
