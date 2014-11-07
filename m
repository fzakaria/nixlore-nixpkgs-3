From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnupg: Default gnupg1compat to gnupg21 and pin git-annex
Date: Fri, 07 Nov 2014 21:22:37 +0000
Message-ID: <4878.patch.155e470ff505@nixpkgs.nixlore.dev>
In-Reply-To: <4878@nixpkgs.nixlore.dev>
References: <4878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4878/commits/155e470ff505e4242126c6570e046c98a36aa5c3
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix     | 2 +-
 pkgs/top-level/haskell-packages.nix | 1 +
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5ede0976d307..88c0b4e62e19 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1269,7 +1269,7 @@ let
 
   gnupg1orig = callPackage ../tools/security/gnupg/1.nix { };
 
-  gnupg1compat = callPackage ../tools/security/gnupg/1compat.nix { gnupg = gnupg20; };
+  gnupg1compat = callPackage ../tools/security/gnupg/1compat.nix { };
 
   # use config.packageOverrides if you prefer original gnupg1
   gnupg1 = gnupg1compat;
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 643bfd56eb81..92484b7afe58 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -3275,6 +3275,7 @@ self : let callPackage = x : y : modifyPrio (newScope self x y); in
     dbus = if pkgs.stdenv.isLinux then self.dbus else null;
     fdoNotify = if pkgs.stdenv.isLinux then self.fdoNotify else null;
     hinotify = if pkgs.stdenv.isLinux then self.hinotify else self.fsnotify;
+    gnupg1 = pkgs.gnupg1.override { gnupg = pkgs.gnupg20; };
   };
 
   githubBackup = callPackage ../applications/version-management/git-and-tools/github-backup {};
