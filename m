From: "Wael Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Remove afterPlugins
Date: Mon, 12 Aug 2019 19:01:24 +0000
Message-ID: <66536.patch.8c3bf0f8761e@nixpkgs.nixlore.dev>
In-Reply-To: <66536@nixpkgs.nixlore.dev>
References: <66536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66536/commits/8c3bf0f8761ebe62601f7e59675f57c8a26b24d6
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/vim-utils.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/misc/vim-plugins/vim-utils.nix b/pkgs/misc/vim-plugins/vim-utils.nix
index cd0fe66060dc..44bc7ec3ced1 100644
--- a/pkgs/misc/vim-plugins/vim-utils.nix
+++ b/pkgs/misc/vim-plugins/vim-utils.nix
@@ -190,7 +190,6 @@ let
     plug ? null,
     customRC ? "",
     beforePlugins ? "",
-    afterPlugins ? "",
   }:
 
     let
@@ -352,8 +351,6 @@ let
   ${neobundleImpl}
   ${nativeImpl}
 
-  ${afterPlugins}
-
   filetype indent plugin on | syn on
 
   ${customRC}
