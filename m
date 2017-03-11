From: "Matt McHenry" <github@matt.mchenryfamily.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pfixtools: patch for unbound API change
Date: Sat, 11 Mar 2017 15:51:58 +0000
Message-ID: <23754.patch.462771310a66@nixpkgs.nixlore.dev>
In-Reply-To: <23754@nixpkgs.nixlore.dev>
References: <23754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23754/commits/462771310a66928ab70e4c17206cd7a2e900a8ce
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is a stop-gap, applying the work-in-progress patch from
https://github.com/Fruneau/pfixtools/pull/21, while we await its
acceptance upstream.
---
 pkgs/servers/mail/postfix/pfixtools.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/mail/postfix/pfixtools.nix b/pkgs/servers/mail/postfix/pfixtools.nix
index b17beeb095f2..69d4b677ff54 100644
--- a/pkgs/servers/mail/postfix/pfixtools.nix
+++ b/pkgs/servers/mail/postfix/pfixtools.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchFromGitHub, git, gperf, pcre, unbound, libev, tokyocabinet, pkgconfig, bash, libsrs2 }:
+{ stdenv, lib, fetchurl, fetchFromGitHub, git, gperf, pcre, unbound, libev, tokyocabinet, pkgconfig, bash, libsrs2 }:
 
 let
   version = "0.9";
@@ -19,6 +19,12 @@ let
     sha256 = "14fxldp29j4vmfmhfgwwi37pj8cz0flm1aykkxlbgakz92d4pm35";
   };
 
+  # from https://github.com/Fruneau/pfixtools/pull/21
+  unboundPatch = fetchurl {
+    url = https://github.com/cpages/pfixtools/commit/bf269dda3c81bb9eaa244b3015d426de38c85ccf.patch;
+    sha256 = "1c50qsmpqg5j49k992hvhsf5ya5ml7ybg7hhm10y90dslkkgh4in";
+  };
+
 in
 
 stdenv.mkDerivation {
@@ -28,6 +34,10 @@ stdenv.mkDerivation {
 
   buildInputs = [git gperf pcre unbound libev tokyocabinet pkgconfig bash libsrs2];
 
+  patches = [
+    unboundPatch
+  ];
+
   postUnpack = ''
     cp -Rp ${libCommonSrc}/* ${srcRoot}/common;
     chmod -R +w ${srcRoot}/common;
