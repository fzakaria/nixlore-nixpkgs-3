From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/binfmt: add relocatable executable support
Date: Sat, 14 Nov 2026 16:35:45 +0000
Message-ID: <587965.rc4574675681@nixpkgs.nixlore.dev>
In-Reply-To: <587965.rc4574618147@nixpkgs.nixlore.dev>
References: <587965@nixpkgs.nixlore.dev> <587965.rc4574618147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587965#discussion_r4574675681
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261114163545.dtOamW7JqKaxB1g7YGkvOgcjBGBHG0Zwe_oXI1Nfey8@z>

> diff --git a/pkgs/os-specific/linux/binfmt-origin/src/script_origin.bpf.c b/pkgs/os-specific/linux/binfmt-origin/src/script_origin.bpf.c
> @@ -0,0 +1,335 @@
> [...]
> +/*
> + * script_origin.bpf.c - $ORIGIN-relative #! interpreters for binfmt_misc
> + *
> + * A binfmt_misc_ops handler for relocatable scripts. The interpreter of
> + * such a script is named relative to the directory holding the script,
> + * in one of two places:
> + *
> + *  - Line 1 is "#!$ORIGIN/<path> [arg]". The script only runs with this

Roger
