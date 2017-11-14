From: "Michael Alan Dorman" <mdorman@ironicdesign.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] melpaPackages.cn-outline: remove
Date: Tue, 14 Nov 2017 01:30:28 +0000
Message-ID: <31642.patch.5f24cf1aa105@nixpkgs.nixlore.dev>
In-Reply-To: <31642@nixpkgs.nixlore.dev>
References: <31642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31642/commits/5f24cf1aa1050ddf80da91880d0f9fd458f8ca0e
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This expression hadn't existed in a while, so stop overriding it.
Fixes #31510.
---
 pkgs/applications/editors/emacs-modes/melpa-packages.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs-modes/melpa-packages.nix b/pkgs/applications/editors/emacs-modes/melpa-packages.nix
index 60cbf486777b..a13093d964e8 100644
--- a/pkgs/applications/editors/emacs-modes/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs-modes/melpa-packages.nix
@@ -50,9 +50,6 @@ self:
       # upstream issue: missing package version
       cmake-mode = markBroken (dontConfigure super.cmake-mode);
 
-      # upstream issue: missing file header
-      cn-outline = markBroken super.cn-outline;
-
       # upstream issue: missing file header
       connection = markBroken super.connection;
 
