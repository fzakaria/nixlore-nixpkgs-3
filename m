From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qmake hook: force copy of binary fixes #29589
Date: Thu, 28 Sep 2017 09:17:14 +0000
Message-ID: <29893.patch.7fb85b733089@nixpkgs.nixlore.dev>
In-Reply-To: <29893@nixpkgs.nixlore.dev>
References: <29893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29893/commits/7fb85b733089b5ccbf2f57363f986001c0f1e36a
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running nix-shell several times in the same folder with a qt program (such as wireshark),
qmake's hook can generate the error "Can't create __nix_qt5__/bin/qmake:
file already exists"
---
 pkgs/development/libraries/qt-5/qtbase-setup-hook.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-5/qtbase-setup-hook.sh b/pkgs/development/libraries/qt-5/qtbase-setup-hook.sh
index e080d99a4aa6..62096b2d3781 100644
--- a/pkgs/development/libraries/qt-5/qtbase-setup-hook.sh
+++ b/pkgs/development/libraries/qt-5/qtbase-setup-hook.sh
@@ -127,7 +127,7 @@ if [ -z "$NIX_QT5_TMP" ]; then
         echo "$subdir/" >> "$NIX_QT5_TMP/nix-support/qt-inputs"
     done
 
-    cp "@dev@/bin/qmake" "$NIX_QT5_TMP/bin"
+    cp -f "@dev@/bin/qmake" "$NIX_QT5_TMP/bin"
     echo "bin/qmake" >> "$NIX_QT5_TMP/nix-support/qt-inputs"
 
     cat >"$NIX_QT5_TMP/bin/qt.conf" <<EOF
