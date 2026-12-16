From: "RSKA3" <149681894+RSKA3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Delete pkgs/by-name/sp/speedcrunch/01-fix-qt6-build.patch
Date: Wed, 16 Dec 2026 00:46:32 +0000
Message-ID: <603014.patch.63d7895ffd37@nixpkgs.nixlore.dev>
In-Reply-To: <603014@nixpkgs.nixlore.dev>
References: <603014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603014/commits/63d7895ffd37bd35b90803dba55e1cb7167e39d1
X-GitHub-Login: RSKA3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sp/speedcrunch/01-fix-qt6-build.patch     | 38 -------------------
 1 file changed, 38 deletions(-)
 delete mode 100644 pkgs/by-name/sp/speedcrunch/01-fix-qt6-build.patch

diff --git a/pkgs/by-name/sp/speedcrunch/01-fix-qt6-build.patch b/pkgs/by-name/sp/speedcrunch/01-fix-qt6-build.patch
deleted file mode 100644
index db42a355309f..000000000000
--- a/pkgs/by-name/sp/speedcrunch/01-fix-qt6-build.patch
+++ /dev/null
@@ -1,38 +0,0 @@
-# Sourced from https://bitbucket.org/heldercorreia/speedcrunch/pull-requests/140/commits
-
-diff --git a/cmake/QtWin32Deploy.cmake b/cmake/QtWin32Deploy.cmake
-
---- a/cmake/QtWin32Deploy.cmake
-+++ b/cmake/QtWin32Deploy.cmake
-@@ -15,7 +15,7 @@ set(qtwin32_QMLPLUGIN_SUFFIX_DEBUG "plugin${qtwin32_DLL_SUFFIX_DEBUG}")
- 
- # Determine the Qt minor version (so '6.4' or '6.5') for version checking. There's unlikely to be enough changes in
- # patch releases to make it worth distinguishing based on those.
--string(REGEX MATCH "[0-9]+[.][0-9]+" qtwin32_QT_MINOR_VERSION ${Qt6Core_VERSION_STRING})
-+string(REGEX MATCH "[0-9]+[.][0-9]+" qtwin32_QT_MINOR_VERSION "${Qt6Core_VERSION}")
- 
- 
- # qtwin32_check_qt_version([STRICT] <version>...)
-diff --git a/math/rational.h b/math/rational.h
---- a/math/rational.h
-+++ b/math/rational.h
-@@ -19,6 +19,8 @@
- #ifndef RATIONAL_H
- #define RATIONAL_H
- 
-+#include <QHash>
-+
- class HNumber;
- class QString;
- 
-@@ -64,6 +66,10 @@ public:
-     QString toString() const;
-     HNumber toHNumber( )const;
-     double toDouble() const;
-+
-+    friend size_t qHash(const Rational &r, size_t seed = 0) {
-+        return qHashMulti(seed, r.m_num, r.m_denom, r.m_valid);
-+    }
- };
- 
- #endif // RATIONAL_H
