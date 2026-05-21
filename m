From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] libsForQt5.qtbase: add fedora patch for openssl 4
Date: Thu, 21 May 2026 14:27:23 +0000
Message-ID: <522675.patch.f8bf11422e51@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/f8bf11422e51e42efd34bd1583c0467cb45e540d
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

openssl 4 makes many types opaque and makes lots of return types
constant, which needs adjustment in qt 5. fedora already did the work
with some very straightforward patches, so borrow their work.
---
 pkgs/development/libraries/qt-5/5.15/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
index 1d2ec39d77dc..506527dd2c80 100644
--- a/pkgs/development/libraries/qt-5/5.15/default.nix
+++ b/pkgs/development/libraries/qt-5/5.15/default.nix
@@ -52,6 +52,12 @@ let
         url = "https://salsa.debian.org/qt-kde-team/qt/qtbase/-/raw/6910758e1141f8ea65a8f2359ac30163d65bf6e2/debian/patches/cross_build_mysql.diff";
         hash = "sha256-tzmmLmMXmeDwRVjdpWekDJvSkrIIlslC12HP7XPcm3E=";
       })
+      # use appropriate accessors for types made opaque and preserve constness
+      (fetchpatch {
+        name = "openssl4-compat.patch";
+        url = "https://src.fedoraproject.org/rpms/qt5-qtbase/raw/5733a2aeafe2753113b4311536cf5a88f90df1ad/f/qtbase-openssl4-opaque-structs.patch";
+        hash = "sha256-o7DDoxYAS+wPcU4JeyGm976Llu49D+NEe2yiBwrPbhQ=";
+      })
     ];
     qtdeclarative = [
       ./qtdeclarative.patch
