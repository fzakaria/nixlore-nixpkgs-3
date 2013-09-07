From: "Danie Roux" <danie@danieroux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] coreutils: Guard against compiler not supporting __builtin_stpncpy_chk
Date: Sat, 07 Sep 2013 14:46:21 +0000
Message-ID: <939.patch.0d7d82bcb135@nixpkgs.nixlore.dev>
In-Reply-To: <939@nixpkgs.nixlore.dev>
References: <939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/939/commits/0d7d82bcb13510bcc2d013f92a75f492d28d4a20
X-GitHub-Login: danieroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From https://lists.macosforge.org/pipermail/macports-dev/2011-July/015263.html:

5) Building with a compiler that doesn't support newer __builtins

If your port uses MacPorts compilers rather than the default compiler,
you may run into trouble with string functions.  You'll see errors at
link time about undefined __builtin_* functions.  If this happens, you
may want to compile with -D_FORTIFY_SOURCE=0 to tell the headers to
use unfortified versions which do not use compiler builtins.
---
 pkgs/tools/misc/coreutils/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
index da3e8d09a237..c4066c89d1d7 100644
--- a/pkgs/tools/misc/coreutils/default.nix
+++ b/pkgs/tools/misc/coreutils/default.nix
@@ -59,6 +59,9 @@ let
 
     NIX_LDFLAGS = stdenv.lib.optionalString selinuxSupport "-lsepol";
 
+    makeFlags = stdenv.lib.optionalString stdenv.isDarwin
+      "CFLAGS=-D_FORTIFY_SOURCE=0";
+
     meta = {
       homepage = http://www.gnu.org/software/coreutils/;
       description = "The basic file, shell and text manipulation utilities of the GNU operating system";
