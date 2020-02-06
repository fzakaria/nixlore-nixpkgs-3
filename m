From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd: split daemon again
Date: Thu, 06 Feb 2020 19:26:34 +0000
Message-ID: <79371.rc376035094@nixpkgs.nixlore.dev>
In-Reply-To: <79371.rc376030493@nixpkgs.nixlore.dev>
References: <79371@nixpkgs.nixlore.dev> <79371.rc376030493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79371#discussion_r376035094
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/fwupd/default.nix b/pkgs/os-specific/linux/firmware/fwupd/default.nix
> @@ -203,6 +209,11 @@ stdenv.mkDerivation rec {
>      "--localstatedir=/var"
>      "--sysconfdir=/etc"
>      "-Dsysconfdir_install=${placeholder "out"}/etc"
> +
> +    # We do not want to place the daemon into lib
> +    "--libexecdir=${placeholder "out"}/libexec"
> +    # Our builder only adds $lib/lib into rpath
> +    "-Dc_link_args=-Wl,-rpath,${placeholder "out"}/lib"

Since Nix does not have `/usr/lib`, every library a program depends on must have path for finding it listed in `DT_RUNPATH` entry in the ELF file. Our generic builder populates the entry for us but apparently only with `lib` outputs. Because the `libfwupdplugin` is in `out` its location is not included so we need to add it manually.

I believe the builder adds every `/lib` directory to entry of every[citation needed] ELF file but superfluous paths (those not containing libraries listed in `DT_NEEDED` entries) are stripped by[citation needed] `strip` setup-hook so there is no cycle.
