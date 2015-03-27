From: "=" <kovirobi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Downgraded Emacs priority, for exuberant ctags
Date: Fri, 27 Mar 2015 12:01:29 +0000
Message-ID: <7026.patch.46d1dd5b113d@nixpkgs.nixlore.dev>
In-Reply-To: <7026@nixpkgs.nixlore.dev>
References: <7026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7026/commits/46d1dd5b113db63949e9e50de405848f6c87c237
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Exuberant ctags works with Emacs among with other editors, and if
installed is probably preferred to Emacs' ctags.
---
 pkgs/applications/editors/emacs-24/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/editors/emacs-24/default.nix b/pkgs/applications/editors/emacs-24/default.nix
index af5c11e69aef..83774206b5c7 100644
--- a/pkgs/applications/editors/emacs-24/default.nix
+++ b/pkgs/applications/editors/emacs-24/default.nix
@@ -57,6 +57,9 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ chaoflow lovek323 simons the-kenny ];
     platforms   = platforms.all;
 
+    # So that Exuberant ctags is preferred
+    priority = 1;
+
     longDescription = ''
       GNU Emacs is an extensible, customizable text editor—and more.  At its
       core is an interpreter for Emacs Lisp, a dialect of the Lisp
