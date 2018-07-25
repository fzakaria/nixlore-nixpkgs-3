From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] POWER9 architecture support : Add initial support to create a powerpc64le boostrap
Date: Wed, 25 Jul 2018 15:06:05 +0000
Message-ID: <44092.rc205146948@nixpkgs.nixlore.dev>
In-Reply-To: <44092.patch.9fed3f64811d@nixpkgs.nixlore.dev>
References: <44092@nixpkgs.nixlore.dev> <44092.patch.9fed3f64811d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44092#discussion_r205146948
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/musl/default.nix b/pkgs/os-specific/linux/musl/default.nix
> @@ -59,6 +59,10 @@ stdenv.mkDerivation rec {
>    ];
>    preConfigure = ''
>      configureFlagsArray+=("--syslibdir=$out/lib")
> +

Please make this conditional on the nix level to avoid rebuilds and be easier to read. Also use `+=` in bash.
