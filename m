From: "Aaron Janse" <aaron@ajanse.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-rebuild: request elevated privileges when necessary
Date: Mon, 11 Mar 2019 04:09:10 +0000
Message-ID: <57333.patch.a8db0437d0e1@nixpkgs.nixlore.dev>
In-Reply-To: <57333@nixpkgs.nixlore.dev>
References: <57333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57333/commits/a8db0437d0e19838eb2d238f101103eed536ac72
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/tools/nixos-rebuild.sh | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/nixos/modules/installer/tools/nixos-rebuild.sh b/nixos/modules/installer/tools/nixos-rebuild.sh
index 6a08c9b4c6c6..4efb486b5813 100644
--- a/nixos/modules/installer/tools/nixos-rebuild.sh
+++ b/nixos/modules/installer/tools/nixos-rebuild.sh
@@ -97,6 +97,20 @@ while [ "$#" -gt 0 ]; do
 done
 
 
+# if necessary, request elevated privileges early on
+if [ "$action" = switch -o "$action" = boot -o "$action" = test -o "$upgrade" = 1 ]; then
+    if [ $EUID != 0 ]; then
+    	if [ -x "$(which sudo 2>/dev/null)" ]; then
+            sudo "$0" "$origArgs"
+            exit $?
+        else
+        	su root -c "$0 $origArgs"
+        	exit $?
+        fi
+    fi
+fi
+
+
 if [ -z "$buildHost" -a -n "$targetHost" ]; then
     buildHost="$targetHost"
 fi
