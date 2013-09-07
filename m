From: "Danie Roux" <danie@danieroux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] gettext: Guard against compiler not supporting __builtin_stpncpy
Date: Sat, 07 Sep 2013 14:46:19 +0000
Message-ID: <939.patch.22d29b2ace19@nixpkgs.nixlore.dev>
In-Reply-To: <939@nixpkgs.nixlore.dev>
References: <939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/939/commits/22d29b2ace19282235b95b706a46c0fb6fd6bf2a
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
 pkgs/development/libraries/gettext/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/gettext/default.nix b/pkgs/development/libraries/gettext/default.nix
index 5468c9f2336d..dbc17ffa1bb2 100644
--- a/pkgs/development/libraries/gettext/default.nix
+++ b/pkgs/development/libraries/gettext/default.nix
@@ -19,6 +19,9 @@ stdenv.mkDerivation (rec {
             "--config-cache"
           ]);
 
+  makeFlags = stdenv.lib.optionalString stdenv.isDarwin
+    "CFLAGS=-D_FORTIFY_SOURCE=0";
+
   # On cross building, gettext supposes that the wchar.h from libc
   # does not fulfill gettext needs, so it tries to work with its
   # own wchar.h file, which does not cope well with the system's
