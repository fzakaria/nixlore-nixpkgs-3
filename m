From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] font-lock-plus: fix eval
Date: Wed, 15 Nov 2017 20:46:48 +0000
Message-ID: <31713.patch.4ad86c5f9676@nixpkgs.nixlore.dev>
In-Reply-To: <31713@nixpkgs.nixlore.dev>
References: <31713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31713/commits/4ad86c5f9676caf20ff0d65880cd6f637fe59fa1
X-GitHub-Login: maiksensi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs-modes/font-lock-plus/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/emacs-modes/font-lock-plus/default.nix b/pkgs/applications/editors/emacs-modes/font-lock-plus/default.nix
index ce4010c98811..7b7004b72f30 100644
--- a/pkgs/applications/editors/emacs-modes/font-lock-plus/default.nix
+++ b/pkgs/applications/editors/emacs-modes/font-lock-plus/default.nix
@@ -1,4 +1,4 @@
-{ fetchurl, stdenv, melpaBuild }:
+{ fetchurl, lib, stdenv, melpaBuild }:
 
 melpaBuild {
   pname = "font-lock-plus";
@@ -16,7 +16,7 @@ melpaBuild {
     name = "font-lock-plus";
   };
 
-  meta = with stdenv.lib; {
+  meta = {
     homepage = "https://melpa.org/#/font-lock+";
     license = lib.licenses.gpl2Plus;
   };
