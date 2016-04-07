From: "Silvio Frischknecht" <github@lupux.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] libksysguard: remove upstream merged patch
Date: Thu, 07 Apr 2016 15:28:07 +0000
Message-ID: <14517.patch.68a7c1db85d6@nixpkgs.nixlore.dev>
In-Reply-To: <14517@nixpkgs.nixlore.dev>
References: <14517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14517/commits/68a7c1db85d61c47f54354da89308bc1d25dddb3
X-GitHub-Login: yokto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/kde-5/plasma-5.6/libksysguard/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/desktops/kde-5/plasma-5.6/libksysguard/default.nix b/pkgs/desktops/kde-5/plasma-5.6/libksysguard/default.nix
index 402b3ce3beee..9c352d76156f 100644
--- a/pkgs/desktops/kde-5/plasma-5.6/libksysguard/default.nix
+++ b/pkgs/desktops/kde-5/plasma-5.6/libksysguard/default.nix
@@ -8,11 +8,6 @@ plasmaPackage {
   name = "libksysguard";
   patches = [
     ./0001-qdiriterator-follow-symlinks.patch
-    (fetchpatch { # should be included on update
-      name = "glibc-2.23-isnan.patch";
-      url = https://github.com/KDE/libksysguard/commit/b0578798eb3.patch;
-      sha256 = "1my5nqp58c5azyi265j261a10wh047zxakprrnpl85mlg7bwskdh";
-    })
   ];
   nativeBuildInputs = [
     extra-cmake-modules
