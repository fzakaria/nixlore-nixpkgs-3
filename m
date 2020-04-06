From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] Cross compilation fixes [april 2020]
Date: Mon, 06 Apr 2020 18:41:46 +0000
Message-ID: <84415.rc404308634@nixpkgs.nixlore.dev>
In-Reply-To: <84415.rc404168002@nixpkgs.nixlore.dev>
References: <84415@nixpkgs.nixlore.dev> <84415.rc404168002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84415#discussion_r404308634
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvpx/default.nix b/pkgs/development/libraries/libvpx/default.nix
> @@ -135,16 +135,10 @@ stdenv.mkDerivation rec {
> [...]
> -    #"--libc="
> -    #"--libdir="
> -    "--enable-external-build"
>      # libvpx darwin targets include darwin version (ie. ARCH-darwinXX-gcc, XX being the darwin version)
>      # See all_platforms: https://github.com/webmproject/libvpx/blob/master/configure
>      # Darwin versions: 10.4=8, 10.5=9, 10.6=10, 10.7=11, 10.8=12, 10.9=13, 10.10=14
> -    "--force-target=${stdenv.hostPlatform.config}${
> +    "--force-target=${stdenv.hostPlatform.parsed.cpu.name}-${stdenv.hostPlatform.parsed.kernel.name}${

I was able to build for aarch64. I think they rewrite it here:

https://github.com/webmproject/libvpx/blob/0c46742f56d06bf284c781bd754eff3b1d97c3c8/build/make/configure.sh#L723
