From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] A selection of cross-compiling fixes
Date: Tue, 24 Apr 2018 19:16:34 +0000
Message-ID: <39420.rc183849430@nixpkgs.nixlore.dev>
In-Reply-To: <39420@nixpkgs.nixlore.dev>
References: <39420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39420#discussion_r183849430
X-GitHub-Login: Ericson2314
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

This should be unconditional. But is it even still needed now that we export that environment variable?
