From: "Andreas H. From" <andro.from@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add support for readline on Mac OS X
Date: Sun, 01 Feb 2015 10:11:53 +0000
Message-ID: <6087.patch.c6b6d27ada2a@nixpkgs.nixlore.dev>
In-Reply-To: <6087@nixpkgs.nixlore.dev>
References: <6087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6087/commits/c6b6d27ada2a950cde3522c7d56528525a553372
X-GitHub-Login: astahfrom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #6085 by solving the issue described here http://stackoverflow.com/questions/8291137/how-do-you-install-the-haskell-readline-library-on-mac-osx
---
 .../development/haskell-modules/configuration-common.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index deccb4c40a92..79f44144cf58 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -401,6 +401,15 @@ self: super: {
   call = markBrokenVersion "0.1.2" super.call;
   rhythm-game-tutorial = dontDistribute super.rhythm-game-tutorial;     # depends on call
 
+  # Can't find the readline library on Mac OS X
+  readline = appendConfigureFlag super.readline
+    ''
+      --extra-include-dirs=${pkgs.readline}/include
+      --extra-lib-dirs=${pkgs.readline}/lib
+      --configure-option=--with-readline-includes=${pkgs.readline}/include
+      --configure-option=--with-readline-libraries=${pkgs.readline}/lib
+    '';
+
 } // {
 
   # Not on Hackage.
