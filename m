From: "Aaron Son" <aaron@snapchat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openjdk/8: Improve clarity of some symlink commands with terminating slash.
Date: Wed, 31 Aug 2016 03:14:18 +0000
Message-ID: <18140.patch.783f8c4a4608@nixpkgs.nixlore.dev>
In-Reply-To: <18140@nixpkgs.nixlore.dev>
References: <18140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18140/commits/783f8c4a460880adce3d6bba39804aa85b01d719
X-GitHub-Login: reltuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/openjdk/8.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/openjdk/8.nix b/pkgs/development/compilers/openjdk/8.nix
index 2ef7d9ebf738..2d4848039d72 100644
--- a/pkgs/development/compilers/openjdk/8.nix
+++ b/pkgs/development/compilers/openjdk/8.nix
@@ -127,8 +127,8 @@ let
 
       # Mirror some stuff in top-level.
       mkdir $out/include $out/share/man
-      ln -s $out/lib/openjdk/include/* $out/include
-      ln -s $out/lib/openjdk/man/* $out/share/man
+      ln -s $out/lib/openjdk/include/* $out/include/
+      ln -s $out/lib/openjdk/man/* $out/share/man/
 
       # jni.h expects jni_md.h to be in the header search path.
       ln -s $out/include/linux/*_md.h $out/include/
