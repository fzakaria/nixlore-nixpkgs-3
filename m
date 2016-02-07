From: "Drew Hess" <src@drewhess.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add explanation for the Emacs OS X headerpad fix.
Date: Sun, 07 Feb 2016 10:28:47 +0000
Message-ID: <12864.patch.c01b2a32ddd2@nixpkgs.nixlore.dev>
In-Reply-To: <12864@nixpkgs.nixlore.dev>
References: <12864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12864/commits/c01b2a32ddd22ca4d58b548d0d8c81c03363d931
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/emacs-24/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/editors/emacs-24/default.nix b/pkgs/applications/editors/emacs-24/default.nix
index 6441eea9a103..c776663fb4b4 100644
--- a/pkgs/applications/editors/emacs-24/default.nix
+++ b/pkgs/applications/editors/emacs-24/default.nix
@@ -62,6 +62,12 @@ stdenv.mkDerivation rec {
   NIX_CFLAGS_COMPILE = stdenv.lib.optionalString (stdenv.isDarwin && withX)
     "-I${cairo}/include/cairo";
 
+  # Occasionally, the Emacs "unexec" method of producing an executable
+  # on OS X will fail if there is not enough room for data segments.
+  # See:
+  #   http://web.mit.edu/Emacs/source/emacs-23.1/src/unexmacosx.c
+  #   https://lists.gnu.org/archive/html/emacs-devel/2013-05/msg00453.html
+  # Increasing the headerpad size fixes this issue.
   NIX_CFLAGS_LINK = stdenv.lib.optionalString stdenv.isDarwin
     "-headerpad_max_install_names";
 
