From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Allow parsing platform configs with arch of `{riscv,wasm}{32,64}`
Date: Thu, 25 Jan 2018 21:35:22 +0000
Message-ID: <34269.rc163974481@nixpkgs.nixlore.dev>
In-Reply-To: <34269.patch.d1478c91c342@nixpkgs.nixlore.dev>
References: <34269@nixpkgs.nixlore.dev> <34269.patch.d1478c91c342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34269#discussion_r163974481
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
> @@ -5,15 +5,18 @@ with lib.lists;
> [...]
>      i686         = { cpu = cpuTypes.i686; };
>      x86_64       = { cpu = cpuTypes.x86_64; };
>      PowerPC      = { cpu = cpuTypes.powerpc; };
>      x86          = { cpu = { family = "x86"; }; };
>      Arm          = { cpu = { family = "arm"; }; };
>      Aarch64      = { cpu = { family = "aarch64"; }; };
>      Mips         = { cpu = { family = "mips"; }; };
> +    Riscv        = { cpu = { family = "riscv"; }; };

Or do we do `RiscV`? Bikeshed! 😁
