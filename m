From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] wrapQtAppsHook: use isELF
Date: Sun, 14 Jul 2019 04:05:21 +0000
Message-ID: <64720.patch.7d6ab0ad7a5a@nixpkgs.nixlore.dev>
In-Reply-To: <64720@nixpkgs.nixlore.dev>
References: <64720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64720/commits/7d6ab0ad7a5a5b1765a6d70b5df861d14e3c3482
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should still prevent things like
scripts from being wrapped.
---
 pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh b/pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh
index 775922c1f4c4..e7d7d1326174 100644
--- a/pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh
+++ b/pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh
@@ -82,6 +82,8 @@ wrapQtAppsHook() {
 
         find "$targetDir" -executable -print0 | while IFS= read -r -d '' file
         do
+            isELF "$file" || continue
+
             if [ -f "$file" ]
             then
                 echo "wrapping $file"
