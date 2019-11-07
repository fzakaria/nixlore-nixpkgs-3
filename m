From: "danbst" <abcz2.uprola@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox-esr v52: build on Hydra
Date: Thu, 07 Nov 2019 10:09:52 +0000
Message-ID: <72969.patch.be8f11f12f76@nixpkgs.nixlore.dev>
In-Reply-To: <72969@nixpkgs.nixlore.dev>
References: <72969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72969/commits/be8f11f12f76643f3191cce753f43bcbbf1add93
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The firefox v52 is indeed unmaintained, insecure FF release, but still the
easiest way to get old Java-based sites working. My bank account site is an
example. It has vulnerabilities defined, so it is not built by Hydra.

Because of pragmatic reasons (avoid building Firefox on laptops) I propose
to bring back build on Hydra. `icedtea` project is still supported and gets
better with time, so to make use of it would be great to have a ready-to-use
browser.

Unfortunately, I can't use firefox-esr-52 from old Nixpkgs checkout
(which still has binaries in Hydra cache), as Glibc version was changed
and is now incompatible with NixOS 19.09 (segfaults).
---
 pkgs/applications/networking/browsers/firefox/packages.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/firefox/packages.nix b/pkgs/applications/networking/browsers/firefox/packages.nix
index ffe1d65c8a16..44e872f45766 100644
--- a/pkgs/applications/networking/browsers/firefox/packages.nix
+++ b/pkgs/applications/networking/browsers/firefox/packages.nix
@@ -1,7 +1,9 @@
-{ lib, callPackage, fetchurl, fetchFromGitHub, overrideCC, gccStdenv, gcc6 }:
+{ lib, callPackage, fetchurl, fetchFromGitHub, overrideCC, gccStdenv, gcc6, config }:
 
 let
 
+  inHydra = config.inHydra or false;
+
   common = opts: callPackage (import ./common.nix opts) {};
 
   # Needed on older branches since rustc: 1.32.0 -> 1.33.0
@@ -62,6 +64,7 @@ rec {
 
     meta = firefox.meta // {
       description = "A web browser built from Firefox Extended Support Release source tree";
+    } // lib.optionalAttrs (!inHydra) {
       knownVulnerabilities = [ "Support ended in August 2018." ];
     };
   }).override {
