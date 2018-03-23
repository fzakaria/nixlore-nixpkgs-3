From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gettext: fix dep on libiconv w/musl
Date: Fri, 23 Mar 2018 23:35:45 +0000
Message-ID: <37718.patch.c3136e543a49@nixpkgs.nixlore.dev>
In-Reply-To: <37718@nixpkgs.nixlore.dev>
References: <37718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37718/commits/c3136e543a49fc082b65a9abd06e831b3ed6e1e8
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAICT this should "always" be provided (gettext dep on libiconv)
but the conditions present are used to avoid a bootstrapping problem
on Linux/glibc since there `iconv == stdenv.cc.libc`.
(see issues linked in expression above modified line)

Fix this on musl by narrowing the check to glibc.

I'm not sure what the Cygwin situation is about, so leaving it alone.
---
 pkgs/development/libraries/gettext/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gettext/default.nix b/pkgs/development/libraries/gettext/default.nix
index 6dec7747c7e8..125f0d653d55 100644
--- a/pkgs/development/libraries/gettext/default.nix
+++ b/pkgs/development/libraries/gettext/default.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ xz xz.bin ];
   # HACK, see #10874 (and 14664)
-  buildInputs = stdenv.lib.optional (!stdenv.isLinux && !hostPlatform.isCygwin) libiconv;
+  buildInputs = stdenv.lib.optional (stdenv.hostPlatform.libc != "glibc" && !hostPlatform.isCygwin) libiconv;
 
   setupHook = ./gettext-setup-hook.sh;
   gettextNeedsLdflags = hostPlatform.libc != "glibc" && !hostPlatform.isMusl;
