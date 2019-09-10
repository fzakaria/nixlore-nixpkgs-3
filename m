From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] wrapGAppsHook: simplify taking env vars
Date: Tue, 10 Sep 2019 06:05:53 +0000
Message-ID: <68402.patch.c54ba9aec997@nixpkgs.nixlore.dev>
In-Reply-To: <68402@nixpkgs.nixlore.dev>
References: <68402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68402/commits/c54ba9aec997005fd41305a4b44b8cd35fea20ce
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

using indirect variable access must be better than eval
---
 pkgs/build-support/setup-hooks/wrap-gapps-hook.sh | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/wrap-gapps-hook.sh b/pkgs/build-support/setup-hooks/wrap-gapps-hook.sh
index 26a1107b85f3..98e2ec9c2e59 100644
--- a/pkgs/build-support/setup-hooks/wrap-gapps-hook.sh
+++ b/pkgs/build-support/setup-hooks/wrap-gapps-hook.sh
@@ -41,8 +41,7 @@ wrapGAppsHook() {
   fi
 
   for v in $wrapPrefixVariables GST_PLUGIN_SYSTEM_PATH_1_0 GI_TYPELIB_PATH GRL_PLUGIN_PATH; do
-    eval local dummy="\$$v"
-    gappsWrapperArgs+=(--prefix $v : "$dummy")
+    gappsWrapperArgs+=(--prefix $v : "${!v}")
   done
 
   if [[ -z "$dontWrapGApps" ]]; then
