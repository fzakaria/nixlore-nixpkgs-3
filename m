From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fixes meson for systemd-boot AArch64 cross-build
Date: Wed, 22 May 2019 23:51:36 +0000
Message-ID: <61847.rc286730813@nixpkgs.nixlore.dev>
In-Reply-To: <61847.rc286394729@nixpkgs.nixlore.dev>
References: <61847@nixpkgs.nixlore.dev> <61847.rc286394729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61847#discussion_r286730813
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/meson/default.nix b/pkgs/development/tools/build-managers/meson/default.nix
> @@ -62,13 +62,16 @@ python3Packages.buildPythonApplication rec {
> [...]
>      [properties]
>      needs_exe_wrapper = true
>  
>      [host_machine]
>      system = '${targetPackages.stdenv.targetPlatform.parsed.kernel.name}'
> -    cpu_family = '${targetPackages.stdenv.targetPlatform.parsed.cpu.family}'
> +    # http://mesonbuild.com/Reference-tables.html#cpu-families
> +    cpu_family = '${if targetPackages.stdenv.isAarch64 then "aarch64" else targetPackages.stdenv.targetPlatform.parsed.cpu.family}'

I wanted to suggest using `….cpu.name` for mesons `cpu_family` instead of what we get from `….cpu.family`, as it seemed to fit better.

I did take a closer look:

`….cpu.name` is correct for the following meson CPU families:
 - `aarch64`
 - `riscv32`
 - `riscv64`

`….cpu.name` is wrong for the following meson CPU families
 - 32 bit arm flavours (the armv7*) ones at least
 - `i686` instead of `x86`
 - `powerpc` / `powerpcle` instead of `ppc`
 - `armv7l

I ignored the ones not available in nixpkgs via `pkgsCross`.

In general, this looks very messy, and hard to test / ensure to keep working.

I'd suggest to instead provide a fixed lookup table / lookup attrset in the meson drv, translating from `parsed.cpu.name` to mesons `cpu_family`.
