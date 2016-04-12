From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: running kde5 applications without kde as desktop manager
Date: Tue, 12 Apr 2016 20:27:21 +0000
Message-ID: <13715.c209089191@nixpkgs.nixlore.dev>
In-Reply-To: <13715@nixpkgs.nixlore.dev>
References: <13715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13715#issuecomment-209089191
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey,
I've found a solution (hack?) for the missing icons problem. While setting `XDG_CURRENT_DESKTOP=kde` globally does fix the icons, it also breaks the Xfce panel. So I changed the existing Qt5 application wrapper to set this. The diff is below. It takes time to rebuild applications but finally KDE5 apps seem to run all right in Xfce.

See some details about the issue is available in an [ubuntu bug report](https://bugs.launchpad.net/ubuntu/+source/dolphin/+bug/1509562). They say it can also be fixed by some "libqt5libqgtk2" package. There it's said that the issue affects Qt5 applications generally, so this hack may be more appropriate than it seems.

```
--- a/pkgs/development/libraries/qt-5/5.5/make-qt-wrapper.sh
+++ b/pkgs/development/libraries/qt-5/5.5/make-qt-wrapper.sh
@@ -15,6 +15,7 @@ wrapQtProgram() {
         --prefix QML2_IMPORT_PATH : "$QML2_IMPORT_PATH" \
         --prefix XDG_CONFIG_DIRS : "$XDG_CONFIG_DIRS" \
         --prefix XDG_DATA_DIRS : "$XDG_DATA_DIRS" \
+        --set XDG_CURRENT_DESKTOP "kde" \
         "$@"
 }

@@ -29,6 +30,7 @@ makeQtWrapper() {
         --prefix QML2_IMPORT_PATH : "$QML2_IMPORT_PATH" \
         --prefix XDG_CONFIG_DIRS : "$XDG_CONFIG_DIRS" \
         --prefix XDG_DATA_DIRS : "$XDG_DATA_DIRS" \
+        --set XDG_CURRENT_DESKTOP "kde" \
         "$@"
 }
```
