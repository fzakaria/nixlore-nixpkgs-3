From: "Jerryx0709" <hujerryx77@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] update-vinegar-kombucha-20261213220021
Date: Tue, 15 Dec 2026 17:44:15 +0000
Message-ID: <602877.patch.8c76a59729ee@nixpkgs.nixlore.dev>
In-Reply-To: <602877@nixpkgs.nixlore.dev>
References: <602877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602877/commits/8c76a59729eefc186e323d87b63a29a1f04caf97
X-GitHub-Login: Jerryx0709
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vinegar/package.nix | 26 ++++++++++++--------------
 1 file changed, 12 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/vi/vinegar/package.nix b/pkgs/by-name/vi/vinegar/package.nix
index 1a892a2ec30e..4c715b89fd8d 100644
--- a/pkgs/by-name/vi/vinegar/package.nix
+++ b/pkgs/by-name/vi/vinegar/package.nix
@@ -32,8 +32,8 @@ let
     name = "kombucha";
     owner = "vinegarhq";
     repo = "kombucha";
-    tag = "20261129140919";
-    hash = "sha256-WviCKN1Ky5ycBXUS4lKGC2O3y2vVH0vifbDIqJwoORY=";
+    tag = "20261213220021";
+    hash = "sha256-jO62tbmR9p+3wJK7/Tbtnx5/Px/cn0u9Tf9hgjM9jDQ==";
     meta.license = lib.licenses.lgpl21Only;
   };
 
@@ -79,6 +79,8 @@ let
             "0012-winex11-Raise-hidden-windows-above-siblings-in-virtu.patch"
             "0013-winex11.drv-Use-the-Win32-move-loop-under-Xwayland.patch"
             "0014-winex11.drv-Don-t-let-the-WM-override-a-withdrawn-de.patch"
+            "0015-winex11.drv-Lock-the-cursor-under-Xwayland-when-it-s.patch"
+            "0016-wined3d-Detach-GL-contexts-from-destroyed-swapchains.patch"
           ];
       });
 in
@@ -125,7 +127,6 @@ buildGoModule (finalAttrs: {
   ];
 
   postPatch = ''
-    substituteInPlace Makefile --replace-fail 'gtk-update-icon-cache' '${lib.getExe' gtk4 "gtk4-update-icon-cache"}'
     substituteInPlace internal/config/config.go \
       --replace-fail 'cfg.Studio.WineRoot = dirs.WinePath' 'cfg.Studio.WineRoot = "${wine}"'
   '';
@@ -138,17 +139,14 @@ buildGoModule (finalAttrs: {
     runHook postBuild
   '';
 
-  # Add getGoDirs to checkPhase since it is not being provided by the buildPhase
-  preCheck = ''
-    getGoDirs() {
-      local type;
-      type="$1"
-      if [ -n "$subPackages" ]; then
-        echo "$subPackages" | sed "s,\(^\| \),\1./,g"
-      else
-        find . -type f -name \*$type.go -exec dirname {} \; | grep -v "/vendor/" | sort --unique | grep -v "$exclude"
-      fi
-    }
+  # We don't have buildGoDir and $exclude due to the Makefile skipping the default Go build phase
+  checkPhase = ''
+    runHook preCheck
+
+    GOFLAGS=''${GOFLAGS//-trimpath/} go test ./...
+
+    runHook postCheck
+
   '';
 
   installPhase = ''
