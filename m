From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] hardening: fix #18995
Date: Sat, 28 Apr 2018 10:40:12 +0000
Message-ID: <28029.c385164346@nixpkgs.nixlore.dev>
In-Reply-To: <28029@nixpkgs.nixlore.dev>
References: <28029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28029#issuecomment-385164346
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fun fact: I did #39463 and other such fixes before this PR got merged and now I rebuilt everything with #39464 again. And several new packages fail their tests because of hardening. A couple of examples (apply #39464 and try building those to confirm):

```diff
diff --git a/pkgs/development/libraries/a52dec/default.nix b/pkgs/development/libraries/a52dec/default.nix
index d8a56a3d28e..264e8795f52 100644
--- a/pkgs/development/libraries/a52dec/default.nix
+++ b/pkgs/development/libraries/a52dec/default.nix
@@ -1,24 +1,28 @@
 {stdenv, fetchurl}:
 
 stdenv.mkDerivation rec {
   name = "a52dec-0.7.4p4";
-  
+
   src = fetchurl {
     url = "${meta.homepage}/files/a52dec-0.7.4.tar.gz";
     sha256 = "0czccp4fcpf2ykp16xcrzdfmnircz1ynhls334q374xknd5747d2";
   };
 
   # From Handbrake
   patches = [
     ./A00-a52-state-t-public.patch
     ./A01-thread-safe.patch
     ./A02-imdct-shutup.patch
     ./A03-automake.patch
   ];
 
+  hardeningDisable = [ "format" ];
+  # # with the above removed
+  # doCheck = false; # fails 1 out of 1 tests with "BAD GLOBAL SYMBOLS"
+
   meta = {
     description = "ATSC A/52 stream decoder";
     homepage = http://liba52.sourceforge.net/;
     platforms = stdenv.lib.platforms.unix;
   };
 }
diff --git a/pkgs/development/libraries/ilmbase/default.nix b/pkgs/development/libraries/ilmbase/default.nix
index 956a8667be5..b088414d377 100644
--- a/pkgs/development/libraries/ilmbase/default.nix
+++ b/pkgs/development/libraries/ilmbase/default.nix
@@ -9,20 +9,26 @@ stdenv.mkDerivation rec {
   };
 
   outputs = [ "out" "dev" ];
 
   preConfigure = ''
     ./bootstrap
   '';
 
   buildInputs = [ automake autoconf libtool which ];
 
+  hardeningDisable = [ "format" ];
+  # # with the above removed
+  # # fails 1 out of 1 tests with
+  # # "lt-ImathTest: testBoxAlgo.cpp:892: void {anonymous}::boxMatrixTransform(): Assertion `b21 == b2' failed"
+  # doCheck = false;
+
   NIX_CFLAGS_LINK = [ "-pthread" ];
 
   patches = [ ./bootstrap.patch ];
 
   meta = with stdenv.lib; {
     homepage = http://www.openexr.com/;
     license = licenses.bsd3;
     platforms = platforms.all;
     maintainers = with maintainers; [ wkennington ];
   };
```
