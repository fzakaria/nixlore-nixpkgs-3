From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/binfmt: add relocatable executable support
Date: Sat, 14 Nov 2026 16:47:59 +0000
Message-ID: <587965.rc4574728917@nixpkgs.nixlore.dev>
In-Reply-To: <587965.patch.e892a93b8fd9@nixpkgs.nixlore.dev>
References: <587965@nixpkgs.nixlore.dev> <587965.patch.e892a93b8fd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587965#discussion_r4574728917
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261114164759.O_12rrUm-fx8RvlpxSM60qM02cqw997glcOnv1I6Rr8@z>

> diff --git a/pkgs/os-specific/linux/binfmt-origin/src/elf_origin.bpf.c b/pkgs/os-specific/linux/binfmt-origin/src/elf_origin.bpf.c
> @@ -0,0 +1,235 @@
> [...]
> +		if (bpf_dynptr_read(&phdr, sizeof(phdr), dp,
> +				    ehdr.e_phoff + i * sizeof(phdr), 0)) {
> +			return false;
> +		}
> +
> +		/* The relocatable header is authoritative; stop looking. */
> +		if (phdr.p_type == PT_INTERP_ORIGIN) {
> +			if (!segment_has_origin(dp, &phdr)) {

If a binary has a PT_INTERP_ORIGIN header but doesn't start with `$ORIGIN/`, that should probably be an executable error (or at least a Linux audit message?).
