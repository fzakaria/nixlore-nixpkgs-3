From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Allow parsing platform configs with arch of `{riscv,wasm}{32,64}`
Date: Fri, 26 Jan 2018 06:10:10 +0000
Message-ID: <34269.rc164038848@nixpkgs.nixlore.dev>
In-Reply-To: <34269.rc163974481@nixpkgs.nixlore.dev>
References: <34269@nixpkgs.nixlore.dev> <34269.rc163974481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34269#discussion_r164038848
X-GitHub-Login: cstrahan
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

The official style seems to be "RISC-V" -- if that doesn't fit the mold, I suppose "RiscV" at least captures the separation of the "RISC" and "V", so "RiscV" seems like a decent compromise and might be better than "Riscv".

With that said, I'm not adamant about it.
