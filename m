From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fixes meson for systemd-boot AArch64 cross-build
Date: Wed, 22 May 2019 22:49:02 +0000
Message-ID: <61847.rc286717730@nixpkgs.nixlore.dev>
In-Reply-To: <61847.rc286394729@nixpkgs.nixlore.dev>
References: <61847@nixpkgs.nixlore.dev> <61847.rc286394729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61847#discussion_r286717730
X-GitHub-Login: samueldr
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

> it's not guaranteed to stay, according to meson docs.

I'm not sure I follow, I don't see anything special about `x86` in their docs, but I don't really know where too look.
