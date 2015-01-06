From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mavericks cannot bootstrap due to missing curl dependencies
Date: Tue, 06 Jan 2015 16:09:05 +0000
Message-ID: <5606.c68885907@nixpkgs.nixlore.dev>
In-Reply-To: <5606@nixpkgs.nixlore.dev>
References: <5606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5606#issuecomment-68885907
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a fix that works for me:

``` patch
--- a/pkgs/tools/networking/curl/default.nix
+++ b/pkgs/tools/networking/curl/default.nix
@@ -33,6 +33,8 @@ stdenv.mkDerivation rec {
   preConfigure = ''
     sed -e 's|/usr/bin|/no-such-path|g' -i.bak configure
     rm src/tool_hugehelp.c
+  '' ++ stdenv.lib.optionalString stdenv.isDarwin '';
+    export DYLD_LIBRARY_PATH=${zlib}/lib:$DYLD_LIBRARY_PATH
   '';

   # make curl honor CURL_CA_BUNDLE & SSL_CERT_FILE
@@ -41,12 +43,19 @@ stdenv.mkDerivation rec {
   '';

   configureFlags = [
+      ( if zlibSupport then "--with-zlib=${zlib}" else "--without-zlib" )
       ( if sslSupport then "--with-ssl=${openssl}" else "--without-ssl" )
       ( if scpSupport then "--with-libssh2=${libssh2}" else "--without-libssh2" )
     ]
     ++ stdenv.lib.optional c-aresSupport "--enable-ares=${c-ares}"
     ++ stdenv.lib.optional gssSupport "--with-gssapi=${gss}";

+  installPhase = stdenv.lib.optionalString stdenv.isDarwin ''
+    for prog in $out/bin/*; do
+      wrapProgram "$prog" --prefix DYLD_LIBRARY_PATH : "${zlib}/lib"
+    done
+  '';
+
   CXX = "g++";
   CXXCPP = "g++ -E";

```
