From: "Alexander Kjeldaas" <ak@formalprivacy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/40] Fix date in version string.
Date: Tue, 15 Apr 2014 14:02:35 +0000
Message-ID: <2281.patch.d6eefe622444@nixpkgs.nixlore.dev>
In-Reply-To: <2281@nixpkgs.nixlore.dev>
References: <2281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2281/commits/d6eefe62244407e33ab5c382d8999932750e507f
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ntp cannot be safely built with useFakeTime because
the version construction system detects how many
times the version string is constructed, and it can
be constructed more than once when the time is
fixed by libfaketime.
---
 pkgs/tools/networking/ntp/default.nix                |  5 +++++
 .../ntp/fixed-date-in-version-string.patch           | 12 ++++++++++++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/tools/networking/ntp/fixed-date-in-version-string.patch

diff --git a/pkgs/tools/networking/ntp/default.nix b/pkgs/tools/networking/ntp/default.nix
index 465f15184f14..1f9c01f501bb 100644
--- a/pkgs/tools/networking/ntp/default.nix
+++ b/pkgs/tools/networking/ntp/default.nix
@@ -16,6 +16,11 @@ stdenv.mkDerivation rec {
   '';
 
   buildInputs = stdenv.lib.optional stdenv.isLinux libcap;
+  # Do not useFakeTime here, as this can create indeterminism
+  # in the version string, because ntp records how many times a
+  # certain file is regenerated, and with libfaketime it can
+  # happen more than once.
+  patches = [ ./fixed-date-in-version-string.patch ];
 
   meta = {
     homepage = http://www.ntp.org/;
diff --git a/pkgs/tools/networking/ntp/fixed-date-in-version-string.patch b/pkgs/tools/networking/ntp/fixed-date-in-version-string.patch
new file mode 100644
index 000000000000..b9f3545edf61
--- /dev/null
+++ b/pkgs/tools/networking/ntp/fixed-date-in-version-string.patch
@@ -0,0 +1,12 @@
+diff -ur ntp-4.2.6p5.orig/scripts/mkver.in ntp-4.2.6p5/scripts/mkver.in
+--- ntp-4.2.6p5.orig/scripts/mkver.in	2010-01-24 11:01:47.000000000 +0100
++++ ntp-4.2.6p5/scripts/mkver.in	2014-04-13 00:01:02.262030824 +0200
+@@ -17,7 +17,7 @@
+  *) ConfStr="${ConfStr}-?" ;;
+ esac
+ 
+-ConfStr="$ConfStr `LC_TIME=C TZ=UTC date`"
++ConfStr="${ConfStr}Thu Jan  1 00:00:01 UTC 1970"
+ 
+ if [ ! -f .version ]; then
+   echo 0 > .version
