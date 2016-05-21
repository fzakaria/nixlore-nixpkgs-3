From: "Michael Alan Dorman" <mdorman@ironicdesign.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] crux: un-mark broken melpa-package version
Date: Sat, 21 May 2016 19:34:32 +0000
Message-ID: <15602.patch.1ab65e6db23c@nixpkgs.nixlore.dev>
In-Reply-To: <15602@nixpkgs.nixlore.dev>
References: <15602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15602/commits/1ab65e6db23cefd800702fa7dbb8c903a2142b2c
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The melpa-stable package still needs to be updated before it can be
unbroken.
---
 pkgs/applications/editors/emacs-modes/melpa-packages.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs-modes/melpa-packages.nix b/pkgs/applications/editors/emacs-modes/melpa-packages.nix
index 3106336a48d6..a0482ef28749 100644
--- a/pkgs/applications/editors/emacs-modes/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs-modes/melpa-packages.nix
@@ -60,9 +60,6 @@ self:
       # upstream issue: missing file header
       connection = markBroken super.connection;
 
-      # upstream issue: missing file header
-      crux = markBroken super.crux;
-
       # upstream issue: missing file header
       dictionary = markBroken super.dictionary;
 
