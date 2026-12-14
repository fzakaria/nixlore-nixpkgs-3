From: "dmfrpro" <dmfrpro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] optee: 4.7.0 -> 4.11.0, add riscv support
Date: Mon, 14 Dec 2026 22:30:55 +0000
Message-ID: <602133.rc4921243586@nixpkgs.nixlore.dev>
In-Reply-To: <602133.rc4918037698@nixpkgs.nixlore.dev>
References: <602133@nixpkgs.nixlore.dev> <602133.rc4918037698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602133#discussion_r4921243586
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214223055.zWNwNNl8_hpSbmilk68rFOXCMUF2f_5Qy4ZKjL183LM@z>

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

> It probably makes sense to exclude that build for now. An end user can always build it themselves in the meantime.

I can exclude targets which are excluded in linaro CI for 4.11 (including broken one with .patch)
