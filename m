From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] xpra: drop conflicting hunk from patch
Date: Mon, 10 Jun 2019 03:04:23 +0000
Message-ID: <62920.patch.f7b8537fbdbd@nixpkgs.nixlore.dev>
In-Reply-To: <62920@nixpkgs.nixlore.dev>
References: <62920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62920/commits/f7b8537fbdbd81e2c8e4c9f67e0be245d598ed53
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/xpra/fix-paths.patch | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/tools/X11/xpra/fix-paths.patch b/pkgs/tools/X11/xpra/fix-paths.patch
index ac8107235be5..6de9dccfb167 100644
--- a/pkgs/tools/X11/xpra/fix-paths.patch
+++ b/pkgs/tools/X11/xpra/fix-paths.patch
@@ -1,14 +1,5 @@
 --- a/setup.py
 +++ b/setup.py
-@@ -1885,7 +1885,7 @@
-     if OSX:
-         pycairo = "py3cairo"
-     else:
--        pycairo = "pycairo"
-+        pycairo = "py3cairo"
-     cython_add(Extension("xpra.client.gtk3.cairo_workaround",
-                 ["xpra/client/gtk3/cairo_workaround.pyx"],
-                 **pkgconfig(pycairo)
 @@ -2363,10 +2363,7 @@
      v4l2_pkgconfig = pkgconfig()
      #fuly warning: cython makes this difficult,
