From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/binfmt: add relocatable executable support
Date: Sat, 14 Nov 2026 16:35:28 +0000
Message-ID: <587965.rc4574674174@nixpkgs.nixlore.dev>
In-Reply-To: <587965.rc4574611138@nixpkgs.nixlore.dev>
References: <587965@nixpkgs.nixlore.dev> <587965.rc4574611138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587965#discussion_r4574674174
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261114163528.Uok9a5-gv3glLDToLtShapeeiYgPSg7gOT20Qk9vIK4@z>

> diff --git a/pkgs/os-specific/linux/binfmt-origin/src/elf_origin.bpf.c b/pkgs/os-specific/linux/binfmt-origin/src/elf_origin.bpf.c
> @@ -0,0 +1,235 @@
> [...]
> + * in one of two places:
> + *
> + *  - a PT_INTERP_ORIGIN program header whose contents are
> + *    "$ORIGIN/<path>\0". PT_INTERP keeps an absolute path, so the binary
> + *    still runs on kernels without this handler as long as that path
> + *    exists. PT_INTERP_ORIGIN is preferred when both are present.
> + *
> + *  - PT_INTERP itself starting with "$ORIGIN/". Such a binary only runs

Fair enough; I thought maybe that was a support we might want.
I'm OK to have it fail fast.
