From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc-arm-embedded: 6-2017-q2-update -> 7-2018-q2-update
Date: Tue, 02 Oct 2018 13:25:27 +0000
Message-ID: <47542.rc221948515@nixpkgs.nixlore.dev>
In-Reply-To: <47542.rc221474875@nixpkgs.nixlore.dev>
References: <47542@nixpkgs.nixlore.dev> <47542.rc221474875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47542#discussion_r221948515
X-GitHub-Login: prusnak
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

I suppose that's the reason why it is handled manually in the original script and failures are silently skipped. We don't want to patch stuff that is part of the package, such as `lib/redboot-crt0.o` which is **ELF 32-bit LSB relocatable, ARM, EABI5 version 1 (SYSV), not stripped** and thus should not be processed via patchElf.
