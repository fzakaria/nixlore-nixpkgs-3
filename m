From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] apparmor: fixup install locations
Date: Wed, 18 Mar 2015 11:40:01 +0000
Message-ID: <6871.patch.b0698d4342a0@nixpkgs.nixlore.dev>
In-Reply-To: <6871@nixpkgs.nixlore.dev>
References: <6871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6871/commits/b0698d4342a0057c019becebc8482ad5ff893f7d
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch fixes install locations for man pages, python modules
and vim scripts. This patch improves but does not fix the user-land
AppArmor utilities (i.e., they can now import the modules they need
but are broken in other ways still).
---
 pkgs/os-specific/linux/apparmor/2.9/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/apparmor/2.9/default.nix b/pkgs/os-specific/linux/apparmor/2.9/default.nix
index b1f424fdf1f6..788297ba3396 100644
--- a/pkgs/os-specific/linux/apparmor/2.9/default.nix
+++ b/pkgs/os-specific/linux/apparmor/2.9/default.nix
@@ -24,6 +24,7 @@ let
     substituteInPlace ./common/Make.rules --replace "/usr/bin/pod2man" "${perl}/bin/pod2man"
     substituteInPlace ./common/Make.rules --replace "/usr/bin/pod2html" "${perl}/bin/pod2html"
     substituteInPlace ./common/Make.rules --replace "/usr/include/linux/capability.h" "${glibc}/include/linux/capability.h"
+    substituteInPlace ./common/Make.rules --replace "/usr/share/man" "share/man"
   '';
 
   libapparmor = stdenv.mkDerivation {
@@ -82,7 +83,7 @@ let
     '';
 
     installPhase = ''
-      make install LANGS="" DESTDIR="$out" BINDIR="$out/bin"
+      make install LANGS="" DESTDIR="$out" BINDIR="$out/bin" VIM_INSTALL_PATH="$out/share" PYPREFIX=""
     '';
 
     meta = apparmor-meta "user-land utilities";
@@ -154,7 +155,7 @@ let
     '';
 
     installPhase = ''
-      make install DESTDIR="$out"
+      make install DESTDIR="$out" EXTRAS_DEST="$out/share/apparmor/extra-profiles"
     '';
 
     meta = apparmor-meta "profiles";
