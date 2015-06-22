From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] perl-Plack: 1.0031 -> 1.0037
Date: Mon, 22 Jun 2015 22:14:09 +0000
Message-ID: <8465.patch.4e7ccc706b8f@nixpkgs.nixlore.dev>
In-Reply-To: <8465@nixpkgs.nixlore.dev>
References: <8465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8465/commits/4e7ccc706b8ff21c04646550f9b509d27898ce2b
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update required the addition of a number of new packages:

 - asa 1.03
 - CGIEmulatePSGI 0.20
 - CGICompile 0.19
 - CGIPSGI 0.15
 - ClassAccessorLite 0.08
 - CookieBaker 0.05
 - Corona 0.1004
 - FCGIClient 0.08
 - FCGIProcManager 0.25
 - HTTPHeadersFast 0.18
 - HTTPServerSimplePSGI 0.16
 - IOHandleUtil 0.01
 - JavaScriptValueEscape 0.07
 - NetFastCGI 0.14
 - NetServerCoro 1.3
 - ParallelPrefork 0.17
 - PlackMiddlewareAuthDigest 0.05
 - PlackMiddlewareConsoleLogger 0.05
 - PlackMiddlewareDeflater 0.12
 - PlackMiddlewareHeader 0.04
 - PlackMiddlewareSession 0.30
 - ProcWait3 0.04
 - ServerStarter 0.30
 - SignalMask 0.008
 - Starlet 0.24
 - TestHexString 0.03
 - Twiggy 0.1025

and the following version changes:

 - PlackMiddlewareDebug 0.14 → 0.16
 - PlackMiddlewareFixMissingBodyInRedirect 0.11 → 0.12
 - PlackMiddlewareMethodOverride 0.10 → 0.14
 - TaskPlack 0.25 → 0.28
 - TestTCP 1.18 → 2.12
---
 pkgs/top-level/perl-packages.nix | 486 +++++++++++++++++++++++++++++--
 1 file changed, 457 insertions(+), 29 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index c9887da4d61c..ddece29ddf5c 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -308,6 +308,19 @@ let self = _self // overrides; _self = with self; {
     };
   };
 
+  asa = buildPerlPackage {
+    name = "asa-1.03";
+    src = fetchurl {
+      url = mirror://cpan/authors/id/A/AD/ADAMK/asa-1.03.tar.gz;
+      sha256 = "22827b5a726d14e879514b3407ea234ce510433b9c61d082d92ad9e11ea827f1";
+    };
+    meta = {
+      description = "Lets your class/object say it works like something else";
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+      maintainers = with maintainers; [ rycee ];
+    };
+  };
+
   AuthenDecHpwd = buildPerlPackage rec {
     name = "Authen-DecHpwd-2.006";
     src = fetchurl {
@@ -1168,6 +1181,38 @@ let self = _self // overrides; _self = with self; {
     };
   };
 
+  CGIEmulatePSGI = buildPerlPackage {
+    name = "CGI-Emulate-PSGI-0.20";
+    src = fetchurl {
+      url = mirror://cpan/authors/id/M/MI/MIYAGAWA/CGI-Emulate-PSGI-0.20.tar.gz;
+      sha256 = "3865106b22b88a0fa55821c84625acdbfa4758b1d341c6abe62613d363e2d3c2";
+    };
+    buildInputs = [ TestRequires ];
+    propagatedBuildInputs = [ HTTPMessage ];
+    meta = {
+      homepage = https://github.com/tokuhirom/p5-cgi-emulate-psgi;
+      description = "PSGI adapter for CGI";
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+      maintainers = with maintainers; [ rycee ];
+    };
+  };
+
+  CGICompile = buildPerlModule {
+    name = "CGI-Compile-0.19";
+    src = fetchurl {
+      url = mirror://cpan/authors/id/M/MI/MIYAGAWA/CGI-Compile-0.19.tar.gz;
+      sha256 = "288c40ec5ebe0a182163f370c20b3645a1dcbd4b0414aa4ead6140c53107543f";
+    };
+    buildInputs = [ ModuleBuildTiny TestNoWarnings TestRequires ];
+    propagatedBuildInputs = [ Filepushd ];
+    meta = {
+      homepage = https://github.com/miyagawa/CGI-Compile;
+      description = "Compile .cgi scripts to a code reference like ModPerl::Registry";
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+      maintainers = with maintainers; [ rycee ];
+    };
+  };
+
   CGICookieXS = buildPerlPackage rec {
     name = "CGI-Cookie-XS-0.18";
     src = fetchurl {
@@ -1198,6 +1243,19 @@ let self = _self // overrides; _self = with self; {
     };
   };
 
+  CGIPSGI = buildPerlPackage {
+    name = "CGI-PSGI-0.15";
+    src = fetchurl {
+      url = mirror://cpan/authors/id/M/MI/MIYAGAWA/CGI-PSGI-0.15.tar.gz;
+      sha256 = "c50dcb10bf8486a9843baed032ad89d879ff2f41c993342dead62f947a598d91";
+    };
+    meta = {
+      description = "Adapt CGI.pm to the PSGI protocol";
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+      maintainers = with maintainers; [ rycee ];
+    };
+  };
+
   CGISession = buildPerlPackage rec {
     name = "CGI-Session-4.48";
     src = fetchurl {
@@ -1280,6 +1338,19 @@ let self = _self // overrides; _self = with self; {
     };
   };
 
+  ClassAccessorLite = buildPerlPackage {
+    name = "Class-Accessor-Lite-0.08";
+    src = fetchurl {
+      url = mirror://cpan/authors/id/K/KA/KAZUHO/Class-Accessor-Lite-0.08.tar.gz;
+      sha256 = "75b3b8ec8efe687677b63f0a10eef966e01f60735c56656ce75cbb44caba335a";
+    };
+    meta = {
+      description = "A minimalistic variant of Class::Accessor";
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+      maintainers = with maintainers; [ rycee ];
+    };
+  };
+
   ClassAutouse = buildPerlPackage {
     name = "Class-Autouse-1.99_02";
     src = fetchurl {
@@ -1739,6 +1810,22 @@ let self = _self // overrides; _self = with self; {
     propagatedBuildInputs = [ CGICookieXS ];
   };
 
+  CookieBaker = buildPerlModule {
+    name = "Cookie-Baker-0.05";
+    src = fetchurl {
+      url = mirror://cpan/authors/id/K/KA/KAZEBURO/Cookie-Baker-0.05.tar.gz;
+      sha256 = "28c0e2bcda793a55d77ab166e6ab6b5eb5c69c58f326d2b550f32a0b9520a98c";
+    };
+    buildInputs = [ TestTime ];
+    propagatedBuildInputs = [ URI ];
+    meta = {
+      homepage = https://github.com/kazeburo/Cookie-Baker;
+      description = "Cookie string generator / parser";
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+      maintainers = with maintainers; [ rycee ];
+    };
+  };
+
   Coro = buildPerlPackage rec {
     name = "Coro-6.41";
     src = fetchurl {
@@ -1752,6 +1839,20 @@ let self = _self // overrides; _self = with self; {
     };
   };
 
+  Corona = buildPerlPackage {
+    name = "Corona-0.1004";
+    src = fetchurl {
+      url = mirror://cpan/authors/id/M/MI/MIYAGAWA/Corona-0.1004.tar.gz;
+      sha256 = "fff5d19e83de7a6d2659f346829826b1652bb666654b8783b119a53454bdaf3c";
+    };
+    propagatedBuildInputs = [ Coro NetServerCoro Plack ];
+    meta = {
+      description = "Coro based PSGI web server";
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+      maintainers = with maintainers; [ rycee ];
+    };
+  };
+
   CPANChanges = buildPerlPackage {
     name = "CPAN-Changes-0.27";
     src = fetchurl {
@@ -3757,6 +3858,33 @@ let self = _self // overrides; _self = with self; {
     buildInputs = [ ];
   };
 
+  FCGIClient = buildPerlPackage {
+    name = "FCGI-Client-0.08";
+    src = fetchurl {
+      url = mirror://cpan/authors/id/T/TO/TOKUHIROM/FCGI-Client-0.08.tar.gz;
+      sha256 = "0a6f710135ff44abd2ef1948fa8a24c4a9e99d071a750332d52aac08bd7570e7";
+    };
+    propagatedBuildInputs = [ AnyMoose ];
+    meta = {
+      description = "Client library for fastcgi protocol";
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+      maintainers = with maintainers; [ rycee ];
+    };
+  };
+
+  FCGIProcManager = buildPerlPackage {
+    name = "FCGI-ProcManager-0.25";
+    src = fetchurl {
+      url = mirror://cpan/authors/id/A/AR/ARODLAND/FCGI-ProcManager-0.25.tar.gz;
+      sha256 = "b9ae1146e2638f3aa477c9ab3ceb728f92c5e36e4cce8f0b5847efad601d024d";
+    };
+    meta = {
+      description = "A Perl-based FastCGI process manager";
+      license = stdenv.lib.licenses.lgpl21Plus;
+      maintainers = with maintainers; [ rycee ];
+    };
+  };
+
   FennecLite = buildPerlModule {
     name = "Fennec-Lite-0.004";
     src = fetchurl {
@@ -4612,6 +4740,22 @@ let self = _self // overrides; _self = with self; {
     };
   };
 
+  HTTPHeadersFast = buildPerlModule {
+    name = "HTTP-Headers-Fast-0.18";
+    src = fetchurl {
+      url = mirror://cpan/authors/id/T/TO/TOKUHIROM/HTTP-Headers-Fast-0.18.tar.gz;
+      sha256 = "414d9b8525b15729cc470cd997486b34cf9350c2dd572712e1c12db295c5ff0c";
+    };
+    buildInputs = [ TestRequires ];
+    propagatedBuildInputs = [ HTTPDate ];
+    meta = {
+      homepage = https://github.com/tokuhirom/HTTP-Headers-Fast;
+      description = "Faster implementation of HTTP::Headers";
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+      maintainers = with maintainers; [ rycee ];
+    };
+  };
+
   HTTPLite = buildPerlPackage rec {
     name = "HTTP-Lite-2.43";
     src = fetchurl {
@@ -4688,6 +4832,22 @@ let self = _self // overrides; _self = with self; {
     };
   };
 
+  HTTPServerSimplePSGI = buildPerlPackage {
+    name = "HTTP-Server-Simple-PSGI-0.16";
+    src = fetchurl {
+      url = mirror://cpan/authors/id/M/MI/MIYAGAWA/HTTP-Server-Simple-PSGI-0.16.tar.gz;
+      sha256 = "5f7ccb8453043b97278492a757328116e11e0352f2854a28a9c634e6e9131dba";
+    };
+    propagatedBuildInputs = [ HTTPServerSimple ];
+    meta = {
+      homepage = https://github.com/miyagawa/HTTP-Server-Simple-PSGI;
+      description = "PSGI handler for HTTP::Server::Simple";
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+      maintainers = with maintainers; [ rycee ];
+    };
+  };
+
+
   I18NLangTags = buildPerlPackage {
     name = "I18N-LangTags-0.35";
     src = fetchurl {
@@ -4780,6 +4940,20 @@ let self = _self // overrides; _self = with self; {
     propagatedBuildInputs = [PerlIOviadynamic];
   };
 
+  IOHandleUtil = buildPerlPackage {
+    name = "IO-Handle-Util-0.01";
+    src = fetchurl {
+      url = mirror://cpan/authors/id/N/NU/NUFFIN/IO-Handle-Util-0.01.tar.gz;
+      sha256 = "d3bc98b3a2b38acae591075d7af2cf99bfcf082874ac3e5c4b2af9019f21e7bc";
+    };
+    propagatedBuildInputs = [ IOString SubExporter TestSimple Testuseok asa ];
+    meta = {
+      description = "Functions for working with IO::Handle like objects";
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+      maintainers = with maintainers; [ rycee ];
+    };
+  };
+
   IOHTML = buildPerlPackage {
     name = "IO-HTML-0.04";
     src = fetchurl {
@@ -5050,6 +5224,20 @@ let self = _self // overrides; _self = with self; {
     };
   };
 
+  JavaScriptValueEscape = buildPerlModule {
+    name = "JavaScript-Value-Escape-0.07";
+    src = fetchurl {
+      url = mirror://cpan/authors/id/K/KA/KAZEBURO/JavaScript-Value-Escape-0.07.tar.gz;
+      sha256 = "9acbda3708ede11f6beae5f112f188c3a9023a4d26c8ecd89aa82bbb6931a3dc";
+    };
+    meta = {
+      homepage = https://github.com/kazeburo/JavaScript-Value-Escape;
+      description = "Avoid XSS with JavaScript value interpolation";
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+      maintainers = with maintainers; [ rycee ];
+    };
+  };
+
   JSON = buildPerlPackage {
     name = "JSON-2.90";
     src = fetchurl {
@@ -7035,6 +7223,20 @@ let self = _self // overrides; _self = with self; {
     doCheck = false;
   };
 
+  NetFastCGI = buildPerlPackage {
+    name = "Net-FastCGI-0.14";
+    src = fetchurl {
+      url = mirror://cpan/authors/id/C/CH/CHANSEN/Net-FastCGI-0.14.tar.gz;
+      sha256 = "1193900a4fd5e9eba9ccd06e138f910921b75207ff8b524b643a88c83eb5596a";
+    };
+    buildInputs = [ TestException TestHexString ];
+    meta = {
+      description = "FastCGI Toolkit";
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+      maintainers = with maintainers; [ rycee ];
+    };
+  };
+
   NetHTTP = buildPerlPackage {
     name = "Net-HTTP-6.06";
     src = fetchurl {
@@ -7109,6 +7311,20 @@ let self = _self // overrides; _self = with self; {
     };
   };
 
+  NetServerCoro = buildPerlPackage {
+    name = "Net-Server-Coro-1.3";
+    src = fetchurl {
+      url = mirror://cpan/authors/id/A/AL/ALEXMV/Net-Server-Coro-1.3.tar.gz;
+      sha256 = "1e1a702b0dd390c3e629f8a9e84cca63b794d1e227957f429b6760107577fb86";
+    };
+    propagatedBuildInputs = [ AnyEvent Coro NetServer ];
+    meta = {
+      description = "A co-operative multithreaded server using Coro";
+      maintainers = with maintainers; [ rycee ];
+      license = stdenv.lib.licenses.mit;
+    };
+  };
+
   NetSMTP = buildPerlPackage {
     name = "Net-SMTP-1.25";
     src = fetchurl {
@@ -7357,6 +7573,21 @@ let self = _self // overrides; _self = with self; {
     };
   };
 
+  ParallelPrefork = buildPerlPackage {
+    name = "Parallel-Prefork-0.17";
+    src = fetchurl {
+      url = mirror://cpan/authors/id/K/KA/KAZUHO/Parallel-Prefork-0.17.tar.gz;
+      sha256 = "0d81de2632281091bd31297de1906e14cae4e845cf32200953b50406859e763b";
+    };
+    buildInputs = [ TestRequires TestSharedFork ];
+    propagatedBuildInputs = [ ClassAccessorLite ListMoreUtils ProcWait3 ScopeGuard SignalMask ];
+    meta = {
+      description = "A simple prefork server framework";
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+      maintainers = with maintainers; [ rycee ];
+    };
+  };
+
   ParamsClassify = buildPerlPackage rec {
     name = "Params-Classify-0.013";
     src = fetchurl {
@@ -7625,61 +7856,126 @@ let self = _self // overrides; _self = with self; {
   };
 
   Plack = buildPerlPackage {
-    name = "Plack-1.0031";
+    name = "Plack-1.0037";
     src = fetchurl {
-      url = mirror://cpan/authors/id/M/MI/MIYAGAWA/Plack-1.0031.tar.gz;
-      sha256 = "0vvppxs36729lggrx4s1gn37lzsm794wfkm3k386bwhkmk7sr31i";
+      url = mirror://cpan/authors/id/M/MI/MIYAGAWA/Plack-1.0037.tar.gz;
+      sha256 = "70be5f33d011b9ffa2b3a6fc7ce0aa15df53f8974e46b2e8e5af5131b1d41c62";
     };
-    buildInputs = [ FileShareDirInstall TestRequires ];
-    propagatedBuildInputs = [ ApacheLogFormatCompiler DevelStackTrace DevelStackTraceAsHTML FileShareDir FilesysNotifySimple HTTPBody HTTPMessage HashMultiValue LWP StreamBuffered TestTCP TryTiny URI ];
+    buildInputs = [ FileShareDirInstall TestRequires IOHandleUtil LWPUserAgent HTTPCookies ];
+    propagatedBuildInputs = [ ApacheLogFormatCompiler CookieBaker DevelStackTrace DevelStackTraceAsHTML FileShareDir FilesysNotifySimple HTTPBody HTTPHeadersFast HTTPMessage HashMultiValue StreamBuffered TestTCP TryTiny URI ];
     meta = {
       homepage = https://github.com/plack/Plack;
       description = "Perl Superglue for Web frameworks and Web Servers (PSGI toolkit)";
+      maintainers = with maintainers; [ rycee ];
       license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
 
-  PlackMiddlewareDebug = buildPerlPackage {
-    name = "Plack-Middleware-Debug-0.14";
+  PlackMiddlewareAuthDigest = buildPerlModule {
+    name = "Plack-Middleware-Auth-Digest-0.05";
     src = fetchurl {
-      url = mirror://cpan/authors/id/M/MI/MIYAGAWA/Plack-Middleware-Debug-0.14.tar.gz;
-      sha256 = "0349563ic6fw4kwx3k3l4v9gq59b5cpymmn1k8bkxsw9n7s10rb9";
+      url = mirror://cpan/authors/id/M/MI/MIYAGAWA/Plack-Middleware-Auth-Digest-0.05.tar.gz;
+      sha256 = "9abd3f929436cd5ecdfb6f3f0d7fdfa11b9407a38c7d6000616a50ede61015eb";
     };
-    buildInputs = [ TestRequires ];
-    propagatedBuildInputs = [ ClassMethodModifiers DataDump FileShareDir ModuleVersions Plack TextMicroTemplate ];
+    buildInputs = [ HTTPMessage LWP ModuleBuildTiny Plack ];
+    propagatedBuildInputs = [ DigestHMAC Plack ];
+    meta = {
+      homepage = https://github.com/miyagawa/Plack-Middleware-Auth-Digest;
+      description = "Digest authentication";
+      maintainers = with maintainers; [ rycee ];
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
+  PlackMiddlewareConsoleLogger = buildPerlModule {
+    name = "Plack-Middleware-ConsoleLogger-0.05";
+    src = fetchurl {
+      url = mirror://cpan/authors/id/M/MI/MIYAGAWA/Plack-Middleware-ConsoleLogger-0.05.tar.gz;
+      sha256 = "55673aca504de2cc34016a45f32c8f7edda4ee4d2802b72d6784d2c41b87fbd9";
+    };
+    buildInputs = [ ModuleBuildTiny TestRequires ];
+    propagatedBuildInputs = [ JavaScriptValueEscape Plack ];
+    meta = {
+      homepage = https://github.com/miyagawa/Plack-Middleware-ConsoleLogger;
+      description = "Write logs to Firebug or Webkit Inspector";
+      maintainers = with maintainers; [ rycee ];
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
+  PlackMiddlewareDebug = buildPerlModule {
+    name = "Plack-Middleware-Debug-0.16";
+    src = fetchurl {
+      url = mirror://cpan/authors/id/M/MI/MIYAGAWA/Plack-Middleware-Debug-0.16.tar.gz;
+      sha256 = "e1e4ff6e9b246fe67547ebac8a3e83d4ae77873f889d1f63411c21c8c6bf96d5";
+    };
+    buildInputs = [ ModuleBuildTiny TestRequires ];
+    propagatedBuildInputs = [ ClassMethodModifiers DataDump FileShareDir Plack TextMicroTemplate ];
     meta = {
+      homepage = https://github.com/miyagawa/Plack-Middleware-Debug;
       description = "Display information about the current request/response";
       license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = with maintainers; [ ocharles ];
+      maintainers = with maintainers; [ ocharles rycee ];
       platforms   = stdenv.lib.platforms.unix;
     };
   };
 
+  PlackMiddlewareDeflater = buildPerlPackage {
+    name = "Plack-Middleware-Deflater-0.12";
+    src = fetchurl {
+      url = mirror://cpan/authors/id/K/KA/KAZEBURO/Plack-Middleware-Deflater-0.12.tar.gz;
+      sha256 = "28da95e7da4c8b5591ac454509c92176cd0842960ce074fde30f9a1075dcc275";
+    };
+    buildInputs = [ TestRequires IOHandleUtil ];
+    propagatedBuildInputs = [ Plack ];
+    meta = {
+      description = "Compress response body with Gzip or Deflate";
+      maintainers = with maintainers; [ rycee ];
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
   PlackMiddlewareFixMissingBodyInRedirect = buildPerlPackage {
-    name = "Plack-Middleware-FixMissingBodyInRedirect-0.11";
+    name = "Plack-Middleware-FixMissingBodyInRedirect-0.12";
     src = fetchurl {
-      url = mirror://cpan/authors/id/S/SW/SWEETKID/Plack-Middleware-FixMissingBodyInRedirect-0.11.tar.gz;
-      sha256 = "eb4d4232344e7da3217347b847736ea55df962d11b870a225315d9241e8fbefb";
+      url = mirror://cpan/authors/id/S/SW/SWEETKID/Plack-Middleware-FixMissingBodyInRedirect-0.12.tar.gz;
+      sha256 = "6c22d069f5a57ac206d4659b28b8869bb9270640bb955efddd451dcc58cdb391";
     };
     buildInputs = [ HTTPMessage Plack ];
     propagatedBuildInputs = [ HTMLParser Plack ];
     meta = {
       homepage = https://github.com/Sweet-kid/Plack-Middleware-FixMissingBodyInRedirect;
       description = "Plack::Middleware which sets body for redirect response, if it's not already set";
+      maintainers = with maintainers; [ rycee ];
       license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
 
-  PlackMiddlewareMethodOverride = buildPerlModule {
-    name = "Plack-Middleware-MethodOverride-0.10";
+  PlackMiddlewareHeader = buildPerlPackage {
+    name = "Plack-Middleware-Header-0.04";
     src = fetchurl {
-      url = mirror://cpan/authors/id/D/DW/DWHEELER/Plack-Middleware-MethodOverride-0.10.tar.gz;
-      sha256 = "f8d6a33b56d69dddd5db289f855e100d86ff39099abe31ef40e2672d0dc5568d";
+      url = mirror://cpan/authors/id/C/CH/CHIBA/Plack-Middleware-Header-0.04.tar.gz;
+      sha256 = "5eb6b9ff72f2d3d56950e23e2bc027150a9c5e7560d73a341a165e1aedea5d5e";
     };
-    propagatedBuildInputs = [ Plack URI ];
+    propagatedBuildInputs = [ Plack ];
+    meta = {
+      description = "Modify HTTP response headers";
+      maintainers = with maintainers; [ rycee ];
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
+  PlackMiddlewareMethodOverride = buildPerlPackage {
+    name = "Plack-Middleware-MethodOverride-0.14";
+    src = fetchurl {
+      url = mirror://cpan/authors/id/A/AR/ARISTOTLE/Plack-Middleware-MethodOverride-0.14.tar.gz;
+      sha256 = "d6f6e25c6299ba7bcab1bee2c1cde7654f254547533ef15559b128667dd60548";
+    };
+    buildInputs = [ Plack URI ];
+    propagatedBuildInputs = [ Plack ];
     meta = {
-      homepage = http://search.cpan.org/dist/Plack-Middleware-MethodOverride/;
       description = "Override REST methods to Plack apps via POST";
+      maintainers = with maintainers; [ rycee ];
       license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -7712,6 +8008,22 @@ let self = _self // overrides; _self = with self; {
     };
   };
 
+  PlackMiddlewareSession = buildPerlModule {
+    name = "Plack-Middleware-Session-0.30";
+    src = fetchurl {
+      url = mirror://cpan/authors/id/M/MI/MIYAGAWA/Plack-Middleware-Session-0.30.tar.gz;
+      sha256 = "ee372beeaa8fb974022d1ebc23e1f1a26b89b1868f91dd15c2921013a4839433";
+    };
+    buildInputs = [ HTTPCookies LWP ModuleBuildTiny TestFatal TestRequires ];
+    propagatedBuildInputs = [ CookieBaker DigestHMAC DigestSHA1 Plack ];
+    meta = {
+      homepage = https://github.com/plack/Plack-Middleware-Session;
+      description = "Middleware for session management";
+      maintainers = with maintainers; [ rycee ];
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
   PlackTestExternalServer = buildPerlPackage {
     name = "Plack-Test-ExternalServer-0.01";
     src = fetchurl {
@@ -8004,6 +8316,19 @@ let self = _self // overrides; _self = with self; {
     };
   };
 
+  ProcWait3 = buildPerlPackage {
+    name = "Proc-Wait3-0.04";
+    src = fetchurl {
+      url = mirror://cpan/authors/id/C/CT/CTILMES/Proc-Wait3-0.04.tar.gz;
+      sha256 = "d056a2af775a880d47c0d10beb60ff2195291a79ab481b99c05e6401293c984a";
+    };
+    meta = {
+      description = "Perl extension for wait3 system call";
+      maintainers = with maintainers; [ rycee ];
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
   Readonly = buildPerlModule rec {
     name = "Readonly-2.00";
     src = fetchurl {
@@ -8219,6 +8544,21 @@ let self = _self // overrides; _self = with self; {
     };
   };
 
+  ServerStarter = buildPerlModule {
+    name = "Server-Starter-0.30";
+    src = fetchurl {
+      url = mirror://cpan/authors/id/K/KA/KAZUHO/Server-Starter-0.30.tar.gz;
+      sha256 = "3f50e283071f8dbe892ae8f3886517cc095fa2773ce1ca030d6cad21f2218e41";
+    };
+    buildInputs = [ TestRequires TestSharedFork TestTCP ];
+    meta = {
+      homepage = https://github.com/kazuho/p5-Server-Starter;
+      description = "A superdaemon for hot-deploying server programs";
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+      maintainers = with maintainers; [ rycee ];
+    };
+  };
+
   SetInfinite = buildPerlPackage {
     name = "Set-Infinite-0.65";
     src = fetchurl {
@@ -8403,6 +8743,20 @@ let self = _self // overrides; _self = with self; {
     };
   };
 
+  SignalMask = buildPerlPackage {
+    name = "Signal-Mask-0.008";
+    src = fetchurl {
+      url = mirror://cpan/authors/id/L/LE/LEONT/Signal-Mask-0.008.tar.gz;
+      sha256 = "043d995b6b249d9ebc04c467db31bb7ddc2e55faa08e885bdb050b1f2336b73f";
+    };
+    propagatedBuildInputs = [ IPCSignal ];
+    meta = {
+      description = "Signal masks made easy";
+      maintainers = with maintainers; [ rycee ];
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
   SortNaturally = buildPerlPackage rec {
     name = "Sort-Naturally-1.03";
     src = fetchurl {
@@ -8411,6 +8765,28 @@ let self = _self // overrides; _self = with self; {
     };
   };
 
+  Starlet = buildPerlPackage {
+    name = "Starlet-0.24";
+    src = fetchurl {
+      url = mirror://cpan/authors/id/K/KA/KAZUHO/Starlet-0.24.tar.gz;
+      sha256 = "71a0e1b48402bc69bafbb13b6b9aeb979eb61893c54840a7e9d49a0e87dc23f2";
+    };
+    buildInputs = [ LWP TestTCP ];
+    propagatedBuildInputs = [ ParallelPrefork Plack ServerStarter ];
+    # The test uses a file that changed in a recent version of Plack.
+    # Change the size and md5sum to match, this makes the test pass.
+    preConfigure = ''
+      substituteInPlace t/08chunked_req.t \
+        --replace 983726ae0e4ce5081bef5fb2b7216950 70546a79c7abb9c497ca91730a0686e4 \
+        --replace 79838 14750
+    '';
+    meta = {
+      description = "A simple, high-performance PSGI/Plack HTTP server";
+      maintainers = with maintainers; [ rycee ];
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
   Starman = buildPerlModule {
     name = "Starman-0.4010";
     src = fetchurl {
@@ -8935,13 +9311,20 @@ let self = _self // overrides; _self = with self; {
     meta.platforms = stdenv.lib.platforms.linux;
   };
 
-  TaskPlack = buildPerlPackage rec {
-    name = "Task-Plack-0.25";
+  TaskPlack = buildPerlModule {
+    name = "Task-Plack-0.28";
     src = fetchurl {
-      url = "mirror://cpan/modules/by-module/Task/${name}.tar.gz";
-      sha256 = "1mk3z7xis1akf8245qgw5mnnsl7570kdidx83nj81kv410pw2v43";
+      url = mirror://cpan/authors/id/M/MI/MIYAGAWA/Task-Plack-0.28.tar.gz;
+      sha256 = "79d52b8806548f3f95ae8d6ac915ba439db8489fe63b139d0ac1729bb29f5c2a";
+    };
+    buildInputs = [ ModuleBuildTiny ];
+    propagatedBuildInputs = [ CGICompile CGIEmulatePSGI CGIPSGI Corona FCGI FCGIClient FCGIProcManager HTTPServerSimplePSGI IOHandleUtil NetFastCGI PSGI Plack PlackMiddlewareAuthDigest PlackMiddlewareConsoleLogger PlackMiddlewareDebug PlackMiddlewareDeflater PlackMiddlewareHeader PlackMiddlewareReverseProxy PlackMiddlewareSession Starlet Starman Twiggy ];
+    meta = {
+      homepage = https://github.com/miyagawa/Task-Plack;
+      description = "Plack bundle";
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+      maintainers = with maintainers; [ rycee ];
     };
-    propagatedBuildInputs = [ Plack PSGI ];
   };
 
   TaskWeaken = buildPerlPackage {
@@ -9417,6 +9800,19 @@ let self = _self // overrides; _self = with self; {
     };
   };
 
+  TestHexString = buildPerlPackage {
+    name = "Test-HexString-0.03";
+    src = fetchurl {
+      url = mirror://cpan/authors/id/P/PE/PEVANS/Test-HexString-0.03.tar.gz;
+      sha256 = "7d4c4cdc192f2594dc78ff75eb2cf4d0561f794b36ee0eacee8c4a1aa8a03f40";
+    };
+    meta = {
+      description = "Test binary strings with hex dump diagnostics";
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+      maintainers = with maintainers; [ rycee ];
+    };
+  };
+
   TestJSON = buildPerlPackage {
     name = "Test-JSON-0.11";
     src = fetchurl {
@@ -9762,15 +10158,17 @@ let self = _self // overrides; _self = with self; {
   };
 
   TestTCP = buildPerlPackage {
-    name = "Test-TCP-1.18";
+    name = "Test-TCP-2.12";
     src = fetchurl {
-      url = mirror://cpan/authors/id/T/TO/TOKUHIROM/Test-TCP-1.18.tar.gz;
-      sha256 = "0flm7x0z7amppi9y6s8mxm0pkrgfihfpfjs0w4i6s80jiss1gfld";
+      url = mirror://cpan/authors/id/T/TO/TOKUHIROM/Test-TCP-2.12.tar.gz;
+      sha256 = "01e159e4b2d9e8a9846a721c892e6faa7effbb9ac4a1b46ae4672e9b7dc0c563";
     };
     propagatedBuildInputs = [ TestSharedFork ];
     meta = {
+      homepage = https://github.com/tokuhirom/Test-TCP;
       description = "Testing TCP program";
       license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+      maintainers = with maintainers; [ rycee ];
     };
   };
 
@@ -9782,6 +10180,20 @@ let self = _self // overrides; _self = with self; {
     };
   };
 
+  TestTime = buildPerlPackage {
+    name = "Test-Time-0.04";
+    src = fetchurl {
+      url = mirror://cpan/authors/id/S/SA/SATOH/Test-Time-0.04.tar.gz;
+      sha256 = "d8c1bc57f9767ae8122fc4ab873bd991cb9ea8e9422c66399acb66770fa5c2ea";
+    };
+    buildInputs = [ FileSlurp ];
+    meta = {
+      description = "Overrides the time() and sleep() core functions for testing";
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+      maintainers = with maintainers; [ rycee ];
+    };
+  };
+
   TestUnitLite = buildPerlPackage {
     name = "Test-Unit-Lite-0.1202";
     src = fetchurl {
@@ -10417,6 +10829,22 @@ let self = _self // overrides; _self = with self; {
     };
   };
 
+  Twiggy = buildPerlPackage {
+    name = "Twiggy-0.1025";
+    src = fetchurl {
+      url = mirror://cpan/authors/id/M/MI/MIYAGAWA/Twiggy-0.1025.tar.gz;
+      sha256 = "d75adf963aa815c971f0f171c694ed008da6016b337c0d3fcd8759cf979da7a8";
+    };
+    buildInputs = [ TestRequires TestTCP PlackMiddlewareDeflater HTTPParserXS ServerStarter LWPUserAgent ];
+    propagatedBuildInputs = [ AnyEvent HTTPMessage Plack TryTiny ];
+    meta = {
+      homepage = https://github.com/miyagawa/Twiggy;
+      description = "AnyEvent HTTP server for PSGI (like Thin)";
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+      maintainers = with maintainers; [ rycee ];
+    };
+  };
+
   UNIVERSALcan = buildPerlPackage {
     name = "UNIVERSAL-can-1.20140328";
     src = fetchurl {
