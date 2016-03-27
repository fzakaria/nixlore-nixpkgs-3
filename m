From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] skype: use clang-built qt4 to fix segfault
Date: Sun, 27 Mar 2016 12:33:21 +0000
Message-ID: <14245.patch.a2529eb44651@nixpkgs.nixlore.dev>
In-Reply-To: <14245@nixpkgs.nixlore.dev>
References: <14245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14245/commits/a2529eb44651077c74801c6f430c609ec9129849
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 8 +++++++-
 pkgs/top-level/release.nix      | 1 +
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8f4991542410..22b39351624a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13505,7 +13505,13 @@ let
 
   siproxd = callPackage ../applications/networking/siproxd { };
 
-  skype = callPackage_i686 ../applications/networking/instant-messengers/skype { };
+  # Needed for skype
+  qt4-clang = qt4.override {
+    stdenv = clangStdenv;
+  };
+  skype = callPackage_i686 ../applications/networking/instant-messengers/skype {
+    qt4 = qt4-clang;
+  };
 
   skype4pidgin = callPackage ../applications/networking/instant-messengers/pidgin-plugins/skype4pidgin { };
 
diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index 254efe056a7a..a7c01c90781d 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -184,6 +184,7 @@ let
       pythonFull = linux;
       sbcl = linux;
       qt3 = linux;
+      qt4-clang = [ "i686-linux" ];
       quake3demo = linux;
       reiserfsprogs = linux;
       rubber = allBut cygwin;
