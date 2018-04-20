From: "Bryan Richter" <b@chreekat.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vim: idiomatic nix filetype plugin
Date: Fri, 20 Apr 2018 14:51:31 +0000
Message-ID: <39260.patch.94fd34a31b92@nixpkgs.nixlore.dev>
In-Reply-To: <39260@nixpkgs.nixlore.dev>
References: <39260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39260/commits/94fd34a31b9228d20c66fbf6815b81354b5091a4
X-GitHub-Login: chreekat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Never modify tabstop. This causes incompatibilities with other
  utilities that expect tabs to always be 8 spaces.
* Add standard boilerplate for system-level filetype plugins.
---
 pkgs/applications/editors/vim/ft-nix-support.patch | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/ft-nix-support.patch b/pkgs/applications/editors/vim/ft-nix-support.patch
index 416ec18cf2ca..25fd4b6ad9fa 100644
--- a/pkgs/applications/editors/vim/ft-nix-support.patch
+++ b/pkgs/applications/editors/vim/ft-nix-support.patch
@@ -85,5 +85,12 @@ new file mode 100644
 --- /dev/null
 +++ b/runtime/ftplugin/nix.vim
 @@ -0,0 +1,2 @@
++" Only do this when not done yet for this buffer
++if exists("b:did_ftplugin")
++  finish
++endif
++let b:did_ftplugin = 1
++
 +" coding conventions
-+setlocal sw=2 ts=2 expandtab
++setlocal shiftwidth=2 expandtab
++let b:undo_ftplugin = "setlocal sw< et<"
