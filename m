From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/binfmt: add relocatable executable support
Date: Sat, 14 Nov 2026 16:24:57 +0000
Message-ID: <587965.rc4574618147@nixpkgs.nixlore.dev>
In-Reply-To: <587965.patch.e892a93b8fd9@nixpkgs.nixlore.dev>
References: <587965@nixpkgs.nixlore.dev> <587965.patch.e892a93b8fd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587965#discussion_r4574618147
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261114162457.wZ6uKGsNpXoN8Rp2GArw9LVRTo5uChlKCPvzCbXuVGw@z>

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

Same as before -- this shebang is valid on systems without the bpf handler, and means `"$PWD/\$ORIGIN/<path>"`. If a script relies on the bpf program it should make sure the first line doesn't point to anything, and use the second shebang variant.
