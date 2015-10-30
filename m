From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] kwin: remove obsolete patch
Date: Fri, 30 Oct 2015 21:47:38 +0000
Message-ID: <10731.patch.0267246f2f78@nixpkgs.nixlore.dev>
In-Reply-To: <10731@nixpkgs.nixlore.dev>
References: <10731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10731/commits/0267246f2f78b52cf12c654ace8af2c76343aebf
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plasma-5.4/kwin/libinput-0.8.patch        | 25 -------------------
 1 file changed, 25 deletions(-)
 delete mode 100644 pkgs/desktops/plasma-5.4/kwin/libinput-0.8.patch

diff --git a/pkgs/desktops/plasma-5.4/kwin/libinput-0.8.patch b/pkgs/desktops/plasma-5.4/kwin/libinput-0.8.patch
deleted file mode 100644
index d0b9658b3bfc..000000000000
--- a/pkgs/desktops/plasma-5.4/kwin/libinput-0.8.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-commit a93a2ab1918630c6d571b5a24379c15a0458d1fa
-Author: Martin Gräßlin <mgraesslin@kde.org>
-Date:   Wed Jan 28 16:20:57 2015 +0100
-
-    Disable libinput integration if >= 0.8 is found
-    
-    libinput 0.8 is incompatible causing the build to fail. As we are in
-    dependency freeze the only option is to disable the build.
-    
-    BUG: 342893
-    FIXED-IN: 5.2.1
-
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 550ef57..8d9c593 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -145,7 +145,7 @@ set_package_properties(UDev PROPERTIES  URL "http://www.freedesktop.org/software
-                                         PURPOSE "Required for input handling on Wayland."
-                         )
- set(HAVE_INPUT FALSE)
--if (Libinput_FOUND AND UDEV_FOUND)
-+if (Libinput_FOUND AND UDEV_FOUND AND Libinput_VERSION VERSION_LESS 0.8)
-     set(HAVE_INPUT TRUE)
- endif()
- 
