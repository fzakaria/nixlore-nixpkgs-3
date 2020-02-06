From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd: split daemon again
Date: Thu, 06 Feb 2020 19:16:55 +0000
Message-ID: <79371.rc376030493@nixpkgs.nixlore.dev>
In-Reply-To: <79371.patch.e5f7dacc93ef@nixpkgs.nixlore.dev>
References: <79371@nixpkgs.nixlore.dev> <79371.patch.e5f7dacc93ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79371#discussion_r376030493
X-GitHub-Login: worldofpeace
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

Everything else I think I understand here, but would you mind explaining this for me?
