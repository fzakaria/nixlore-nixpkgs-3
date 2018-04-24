From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] A selection of cross-compiling fixes
Date: Tue, 24 Apr 2018 20:13:13 +0000
Message-ID: <39420.rc183864676@nixpkgs.nixlore.dev>
In-Reply-To: <39420.rc183849430@nixpkgs.nixlore.dev>
References: <39420@nixpkgs.nixlore.dev> <39420.rc183849430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39420#discussion_r183864676
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nfs-utils/default.nix b/pkgs/os-specific/linux/nfs-utils/default.nix
> @@ -37,7 +39,10 @@ in stdenv.mkDerivation rec {
>        "--with-systemd=$(out)/etc/systemd/system"
>        "--enable-libmount-mount"
>      ]
> -    ++ lib.optional (stdenv ? glibc) "--with-rpcgen=${stdenv.glibc.bin}/bin/rpcgen";
> +    ++ lib.optional (stdenv ? glibc) "--with-rpcgen=${stdenv.glibc.bin}/bin/rpcgen"
> +    ++ stdenv.lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [

Huh, indeed this doesn't appear to be necessary any more yet I thought I had already kicked out the patches that proved to be redundant.
