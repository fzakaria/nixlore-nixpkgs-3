From: "Tom Bereknyei" <tom@rebelliondefense.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/21] Simplify setuphook. Re-use existing gawk.sh
Date: Sat, 08 Dec 2018 09:27:37 +0000
Message-ID: <51721.patch.e21a348a7138@nixpkgs.nixlore.dev>
In-Reply-To: <51721@nixpkgs.nixlore.dev>
References: <51721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51721/commits/e21a348a7138b012db4c9945fbd8edc4565f31a2
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/gawk/gawkextlib.nix       | 3 +--
 pkgs/tools/text/gawk/setup-hook-extlib.sh | 1 -
 pkgs/tools/text/gawk/setup-hook.sh        | 7 ++++++-
 3 files changed, 7 insertions(+), 4 deletions(-)
 delete mode 100644 pkgs/tools/text/gawk/setup-hook-extlib.sh

diff --git a/pkgs/tools/text/gawk/gawkextlib.nix b/pkgs/tools/text/gawk/gawkextlib.nix
index 704ff96321db..15732e59ef91 100644
--- a/pkgs/tools/text/gawk/gawkextlib.nix
+++ b/pkgs/tools/text/gawk/gawkextlib.nix
@@ -37,6 +37,7 @@ let
       '';
 
       setupHook = ./setup-hook.sh;
+      inherit gawk;
 
       doCheck = stdenv.isLinux;
 
@@ -62,8 +63,6 @@ let
     postInstall = ''
       cp ../lib/gawkextlib.h $out/lib/.
     '';
-    setupHook = ./setup-hook-extlib.sh;
-    awklibpath = "${gawk}/lib/gawk";
   });
 in {
 
diff --git a/pkgs/tools/text/gawk/setup-hook-extlib.sh b/pkgs/tools/text/gawk/setup-hook-extlib.sh
deleted file mode 100644
index 88565479ed32..000000000000
--- a/pkgs/tools/text/gawk/setup-hook-extlib.sh
+++ /dev/null
@@ -1 +0,0 @@
-export AWKLIBPATH="${AWKLIBPATH-}${AWKLIBPATH:+:}"@awklibpath@:@out@/lib
diff --git a/pkgs/tools/text/gawk/setup-hook.sh b/pkgs/tools/text/gawk/setup-hook.sh
index b2e6ba813473..899e845aaf50 100644
--- a/pkgs/tools/text/gawk/setup-hook.sh
+++ b/pkgs/tools/text/gawk/setup-hook.sh
@@ -1 +1,6 @@
-export AWKLIBPATH="${AWKLIBPATH-}${AWKLIBPATH:+:}"@out@/lib
+local oldOpts="-u"
+shopt -qo nounset || oldOpts="+u"
+set +u
+. @gawk@/etc/profile.d/gawk.sh
+gawklibpath_append @out@/lib
+set "$oldOpts"
