From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] qt54.qtbase: fix path typo in resolv patch
Date: Tue, 29 Mar 2016 14:52:27 +0000
Message-ID: <14301.patch.2424d84f3cf8@nixpkgs.nixlore.dev>
In-Reply-To: <14301@nixpkgs.nixlore.dev>
References: <14301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14301/commits/2424d84f3cf86b20435ab10099b71fe1a085b8c1
X-GitHub-Login: Balletie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a bug fix from master.

(cherry picked from commit 9e743fd1519ceb447baa715edea558db1c4d160c)
---
 pkgs/development/libraries/qt-5/5.4/0004-dlopen-resolv.patch | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-5/5.4/0004-dlopen-resolv.patch b/pkgs/development/libraries/qt-5/5.4/0004-dlopen-resolv.patch
index e6b921b771d3..5d523bc4bf98 100644
--- a/pkgs/development/libraries/qt-5/5.4/0004-dlopen-resolv.patch
+++ b/pkgs/development/libraries/qt-5/5.4/0004-dlopen-resolv.patch
@@ -17,7 +17,7 @@ index 8c5a0eb..27ebf16 100644
  #endif
      {
 -        lib.setFileName(QLatin1String("resolv"));
-+        lib.setFileName(QLatin1String("@glibc/lib/resolv"));
++        lib.setFileName(QLatin1String("@glibc@/lib/resolv"));
          if (!lib.load())
              return;
      }
