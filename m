From: "dmfrpro" <dmfrpro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] optee: 4.7.0 -> 4.11.0, add riscv support
Date: Tue, 15 Dec 2026 00:12:01 +0000
Message-ID: <602133.rc4922270834@nixpkgs.nixlore.dev>
In-Reply-To: <602133.rc4907132680@nixpkgs.nixlore.dev>
References: <602133@nixpkgs.nixlore.dev> <602133.rc4907132680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602133#discussion_r4922270834
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215001201.pBAwvfrjLYdjRc4Ycdq2ha1iXNVN31B_nUKLQk5OLHg@z>

> diff --git a/pkgs/misc/optee-os/default.nix b/pkgs/misc/optee-os/default.nix
> @@ -120,28 +155,157 @@ let
> [...]
> +  opteeAltera = buildOptee {
> +    platform = "altera";
> +    extraMeta.platforms = [ "aarch64-linux" ];
> +  };
> +
> +  opteeAutomotiveRd1ae = buildOptee {
> +    platform = "automotive_rd";
> +    patches = [ ./rd1ae-max-pe-per-cpu.patch ];

removed
