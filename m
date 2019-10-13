From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] qtbase-setup-hook.sh: do not use NIX_CFLAGS_COMPILE uninitialized
Date: Sun, 13 Oct 2019 18:59:45 +0000
Message-ID: <71089.patch.fa30df12c330@nixpkgs.nixlore.dev>
In-Reply-To: <71089@nixpkgs.nixlore.dev>
References: <71089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71089/commits/fa30df12c3309bef841f1aa9325b79c3cce490ec
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh b/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
index 3af0b3594994..b44b43376763 100644
--- a/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
+++ b/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
@@ -19,7 +19,7 @@ qtDocPrefix=@qtDocPrefix@
 # Disable debug symbols if qtbase was built without debugging.
 # This stops -dev paths from leaking into other outputs.
 if [ -z "@debug@" ]; then
-    NIX_CFLAGS_COMPILE="${NIX_CFLAGS_COMPILE}${NIX_CFLAGS_COMPILE:+ }-DQT_NO_DEBUG"
+    NIX_CFLAGS_COMPILE="${NIX_CFLAGS_COMPILE-}${NIX_CFLAGS_COMPILE:+ }-DQT_NO_DEBUG"
 fi
 
 # Integration with CMake:
