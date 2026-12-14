From: "dmfrpro" <dmfrpro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] optee: 4.7.0 -> 4.11.0, add riscv support
Date: Mon, 14 Dec 2026 23:41:22 +0000
Message-ID: <602133.rc4921968845@nixpkgs.nixlore.dev>
In-Reply-To: <602133.rc4921885209@nixpkgs.nixlore.dev>
References: <602133@nixpkgs.nixlore.dev> <602133.rc4921885209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602133#discussion_r4921968845
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214234122.YXNeIfW2rQAkAyn3vj250HLrxSxCiCiXAIHTBbgpmhA@z>

> diff --git a/pkgs/misc/optee-os/default.nix b/pkgs/misc/optee-os/default.nix
> @@ -24,18 +26,44 @@ let
> [...]
>  
>      let
> -      inherit (stdenv.hostPlatform) is32bit is64bit;
> +      inherit (stdenv.hostPlatform)
> +        is64bit
> +        isAarch32
> +        isAarch64
> +        isRiscV

sure, uno momento
