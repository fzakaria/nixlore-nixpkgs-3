From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] new package: nfd
Date: Tue, 20 Jan 2015 13:42:12 +0000
Message-ID: <4954.c70654381@nixpkgs.nixlore.dev>
In-Reply-To: <4954@nixpkgs.nixlore.dev>
References: <4954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4954#issuecomment-70654381
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This needs a minor change to build on a chrooted machine (tried atop recent master):

``` patch
--- a/pkgs/development/libraries/nfd/default.nix
+++ b/pkgs/development/libraries/nfd/default.nix
@@ -11,6 +11,7 @@ stdenv.mkDerivation {
   };
   buildInputs = [ doxygen boost pkgconfig openssl python pythonPackages.sphinx ndn-cxx graphviz libpcap];
   preConfigure = ''
+    patchShebangs ./waf
     ./waf configure \
       --boost-includes=${boost.dev}/include \
       --boost-libs=${boost.lib}/lib \
```

But the runtime config is still a problem, right? So this shouldn't be merged yet?
