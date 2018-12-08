From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/21] remove custom installPhase, make install should work just fine
Date: Sat, 08 Dec 2018 09:27:47 +0000
Message-ID: <51721.patch.c5797ad0c96a@nixpkgs.nixlore.dev>
In-Reply-To: <51721@nixpkgs.nixlore.dev>
References: <51721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51721/commits/c5797ad0c96a6361dbc632d2f06d71bf993e0686
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/gawk/gawkextlib.nix | 11 +----------
 pkgs/tools/text/gawk/setup-hook.sh  |  2 +-
 2 files changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/tools/text/gawk/gawkextlib.nix b/pkgs/tools/text/gawk/gawkextlib.nix
index 4e7da1404ab3..51001ffdb901 100644
--- a/pkgs/tools/text/gawk/gawkextlib.nix
+++ b/pkgs/tools/text/gawk/gawkextlib.nix
@@ -38,17 +38,8 @@ let
         postPatch = ''
           cd ${name}
         '';
-        installPhase = ''
-          runHook preInstall
-          mkdir -p $out/lib
-          cp ./.libs/* $out/lib
-        '' + (stdenv.lib.optionalString (!is_extension) ''
-          cp ../lib/gawkextlib.h $out/lib/.
-        '') + ''
-          runHook postInstall
-        '';
 
-        setupHook = ./setup-hook.sh;
+        setupHook = if is_extension then ./setup-hook.sh else null;
         inherit gawk;
 
         inherit doCheck;
diff --git a/pkgs/tools/text/gawk/setup-hook.sh b/pkgs/tools/text/gawk/setup-hook.sh
index 899e845aaf50..d568cb8c7dd9 100644
--- a/pkgs/tools/text/gawk/setup-hook.sh
+++ b/pkgs/tools/text/gawk/setup-hook.sh
@@ -2,5 +2,5 @@ local oldOpts="-u"
 shopt -qo nounset || oldOpts="+u"
 set +u
 . @gawk@/etc/profile.d/gawk.sh
-gawklibpath_append @out@/lib
+gawklibpath_append @out@/lib/gawk
 set "$oldOpts"
