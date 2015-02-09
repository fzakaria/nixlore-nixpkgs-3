From: "Eric Seidel" <gridaphobe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] emacs: add ac-haskell-process and update auto-complete
Date: Mon, 09 Feb 2015 00:40:09 +0000
Message-ID: <6250.patch.07ebc363c829@nixpkgs.nixlore.dev>
In-Reply-To: <6250@nixpkgs.nixlore.dev>
References: <6250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6250/commits/07ebc363c829f5ccc2ff829e9ca28f7a3cc008c3
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs-24/packages/default.nix     | 23 +++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/emacs-24/packages/default.nix b/pkgs/applications/editors/emacs-24/packages/default.nix
index 8f9c1647d8e0..8b757621238e 100644
--- a/pkgs/applications/editors/emacs-24/packages/default.nix
+++ b/pkgs/applications/editors/emacs-24/packages/default.nix
@@ -21,6 +21,18 @@ let
 in
 
 rec {
+  ac-haskell-process = melpa.mkDerivation (self: {
+    pname   = "ac-haskell-process";
+    version = "0.5";
+    src = fetchFromGitHub {
+      owner  = "purcell";
+      repo   = self.pname;
+      rev    = self.version;
+      sha256 = "0dlrhc1dmzgrjvcnlqvm6clyv0r6zray6qqliqngy14880grghbm";
+    };
+    packageRequires = [ auto-complete haskell-mode ];
+  });
+
   ace-jump-mode = melpa.mkDerivation (self: {
     pname   = "ace-jump-mode";
     version = "20140616";
@@ -69,11 +81,14 @@ rec {
   
   auto-complete = melpa.mkDerivation (self: {
     pname = "auto-complete";
-    version = "1.3.1";
-    src = fetchurl {
-      url = "http://cx4a.org/pub/auto-complete/${self.fname}.tar.bz2";
-      sha256 = "124qxfp0pcphwlmrasbfrci48brxnrzc38h4wcf2sn20x1mvcrlj";
+    version = "1.4.0";
+    src = fetchFromGitHub {
+      owner = self.pname;
+      repo  = self.pname;
+      rev   = "v${self.version}";
+      sha256 = "050lb8qjq7ra35mqp6j6qkwbvq5zj3yhz73aym5kf1vjd42rmjcw";
     };
+    packageRequires = [ popup ];
     meta = {
       description = "Auto-complete extension for Emacs";
       homepage = http://cx4a.org/software/auto-complete/;
