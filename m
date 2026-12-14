From: "dmfrpro" <dmfrpro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] optee: 4.7.0 -> 4.11.0, add riscv support
Date: Mon, 14 Dec 2026 22:21:58 +0000
Message-ID: <602133.rc4921144219@nixpkgs.nixlore.dev>
In-Reply-To: <602133.rc4918037698@nixpkgs.nixlore.dev>
References: <602133@nixpkgs.nixlore.dev> <602133.rc4918037698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602133#discussion_r4921144219
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214222158.nXSceiZKo7J15GgQOvYSOYfzGoZSv_Idpu_FKaMk3pw@z>

> diff --git a/pkgs/by-name/sc/scp-firmware-source/package.nix b/pkgs/by-name/sc/scp-firmware-source/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  pname = "scp-firmware";
> +  version = "0-unstable-2025-05-13";
> +
> +  src = fetchFromGitLab {
> +    domain = "git.gitlab.arm.com";
> +    owner = "firmware";
> +    repo = "SCP-firmware";
> +    rev = "0d48080449e3bd3e5218a31c5f24a6068004c5af";

`product/optee/stm32mp2/sub-stm32mp2.mk` is needed for stm32 target but is missing in 2.16 tag
