From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot link to binary
Date: Sat, 29 Apr 2017 16:00:47 +0000
Message-ID: <25284.c298177506@nixpkgs.nixlore.dev>
In-Reply-To: <25284@nixpkgs.nixlore.dev>
References: <25284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25284#issuecomment-298177506
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Someone will hopefully correct me if I'm wrong but I believe the issue here is that some of the libraries are being loaded dynamically at runtime via `dlopen()` which doesn't search through `RUNPATH`. One solution is to wrap the original binary while setting `$LD_LIBRARY_PATH` as needed:

```diff
--- default.orig.nix    2017-04-29 15:09:38.386806062 +0100
+++ default.nix 2017-04-29 16:38:36.801235529 +0100
@@ -27,6 +27,7 @@
 , udev
 , libxkbcommon
 , xorg
+, makeWrapper
 }:

 stdenv.mkDerivation rec {
@@ -79,6 +80,8 @@
      xorg.libxkbfile
    ];

+   buildInputs = [ makeWrapper ];
+
    phases = [ "unpackPhase" ];

    unpackPhase = ''
@@ -100,6 +103,8 @@
      patchelf --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
          --set-rpath $binrp:$out/lib:${stdenv.cc.cc.lib}/lib:${lib.makeLibraryPath propagatedBuildInputs } \
          $out/usr/share/nylas-mail/nylas
+     wrapProgram $out/usr/share/nylas-mail/nylas \
+      --set LD_LIBRARY_PATH "${xorg.libxkbfile}/lib:${libgnome_keyring}/lib";
    '';

    meta = {
```

When invoked via wrapper the application starts without on issues for me but I haven't tested any of the functionality. HTH.
