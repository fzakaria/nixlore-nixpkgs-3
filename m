From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc-arm-embedded: 6-2017-q2-update -> 7-2018-q2-update
Date: Tue, 02 Oct 2018 10:45:28 +0000
Message-ID: <47542.rc221903437@nixpkgs.nixlore.dev>
In-Reply-To: <47542.rc221474875@nixpkgs.nixlore.dev>
References: <47542@nixpkgs.nixlore.dev> <47542.rc221474875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47542#discussion_r221903437
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc-arm-embedded/7/default.nix b/pkgs/development/compilers/gcc-arm-embedded/7/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  dontPatchELF = true;
> +  dontStrip = true;
> +
> +  preFixup = ''
> +    find $out -type f | while read f; do
> +      patchelf $f > /dev/null 2>&1 || continue
> +      patchelf --set-interpreter $(cat ${stdenv.cc}/nix-support/dynamic-linker) "$f" || true
> +      patchelf --set-rpath ${stdenv.lib.makeLibraryPath [ "$out" stdenv.cc.cc ncurses5 python27 ]} "$f" || true

cc @dezgeg it currently fails on 

```
$ patchelf --remove-rpath /nix/store/0bvwvmaz3rd8iz3zc3vyclwid0sfbbhg-gcc-arm-embedded-7-2018-q2-update/arm-none-eabi/lib/redboot-crt0.o
wrong ELF type
```

```
$ file /nix/store/0bvwvmaz3rd8iz3zc3vyclwid0sfbbhg-gcc-arm-embedded-7-2018-q2-update/arm-none-eabi/lib/redboot-crt0.o
/nix/store/0bvwvmaz3rd8iz3zc3vyclwid0sfbbhg-gcc-arm-embedded-7-2018-q2-update/arm-none-eabi/lib/redboot-crt0.o: ELF 32-bit LSB relocatable, ARM, EABI5 version 1 (SYSV), not stripped
```

https://dl.thalheim.io/e2GdCQGJnobRgFI7F3B73w/auto-patchelf-hook-error.log

I thought I saw some architecture related code in the hook. But I suppose this is not handled yet right?
