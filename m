From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meson.setupHook: pass every ninjaFlags element to meson-test-prereq
Date: Sun, 13 Dec 2026 05:48:39 +0000
Message-ID: <601707.patch.359049312b05@nixpkgs.nixlore.dev>
In-Reply-To: <601707@nixpkgs.nixlore.dev>
References: <601707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601707/commits/359049312b057affaa31b7f94197179a6c72794e
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/me/meson/setup-hook.sh | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/me/meson/setup-hook.sh b/pkgs/by-name/me/meson/setup-hook.sh
index 6548008d6662..75905357d0e8 100644
--- a/pkgs/by-name/me/meson/setup-hook.sh
+++ b/pkgs/by-name/me/meson/setup-hook.sh
@@ -75,7 +75,10 @@ mesonCheckPhase() {
         buildCores="$NIX_BUILD_CORES"
     fi
 
-    TERM=dumb ninja -j"$buildCores" $ninjaFlags "${ninjaFlagsArray[@]}" meson-test-prereq
+    local -a prereqFlagsArray=("-j$buildCores")
+    concatTo prereqFlagsArray ninjaFlags ninjaFlagsArray
+
+    TERM=dumb ninja "${prereqFlagsArray[@]}" meson-test-prereq
 
     # Parallel checking is enabled by default.
     local testCores=1
