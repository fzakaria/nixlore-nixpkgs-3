From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iwd: split ell to separate derivation, update iwd and ell
Date: Tue, 23 Apr 2019 03:05:27 +0000
Message-ID: <60058.rc277504501@nixpkgs.nixlore.dev>
In-Reply-To: <60058.patch.3412b701e5ab@nixpkgs.nixlore.dev>
References: <60058@nixpkgs.nixlore.dev> <60058.patch.3412b701e5ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60058#discussion_r277504501
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/iwd/default.nix b/pkgs/os-specific/linux/iwd/default.nix
> @@ -23,7 +18,8 @@ in stdenv.mkDerivation rec {
>    ];
>  
>    buildInputs = [
> -    readline
> +    ell
> +    readline80

wouldn't it be cleaner to do `callPackage { readline = readline80 }`
