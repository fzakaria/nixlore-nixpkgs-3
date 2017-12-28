From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] darwin.Libsystem: export i386 symbols
Date: Thu, 28 Dec 2017 17:34:45 +0000
Message-ID: <23432.rc158975622@nixpkgs.nixlore.dev>
In-Reply-To: <23432.patch.ab7695be1523@nixpkgs.nixlore.dev>
References: <23432@nixpkgs.nixlore.dev> <23432.patch.ab7695be1523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23432#discussion_r158975622
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/default.nix b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/default.nix
> @@ -89,14 +99,24 @@ appleDerivation rec {
> [...]
> +       -o $out/lib/libSystem.B.i386.dylib \
> +       -compatibility_version 1.0 \
> +       -current_version 1226.10.1 \
> +       -reexport_library $out/lib/system/libsystem_c.i386.dylib \
> +       -reexport_library $out/lib/system/libsystem_kernel.i386.dylib \
> +       $args
> +
> +    lipo -create $out/lib/libSystem.B.x86_64.dylib $out/lib/libSystem.B.i386.dylib -output $out/lib/libSystem.B.dylib

This doesn't play very well with ```stdenv/darwin/make-bootstrap-tools.nix```. In its ```build``` phase it will not pack ```libSystem.B.dylib```, instead remakes during the ```unpack``` phase. The problem is that other bootstrap tools binaries will depend on ```libSystem.B.x86_64.dylib``` which doesn't exist on the real darwin system. I guess I need to figure out a way to get rid of ```$out/lib/libSystem.B.x86_64.dylib``` and ```$out/lib/libSystem.B.i386.dylib``` which are needed when the gluing is done with ```lipo```.
