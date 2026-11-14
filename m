From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/binfmt: add relocatable executable support
Date: Sat, 14 Nov 2026 16:23:33 +0000
Message-ID: <587965.rc4574611138@nixpkgs.nixlore.dev>
In-Reply-To: <587965.patch.e892a93b8fd9@nixpkgs.nixlore.dev>
References: <587965@nixpkgs.nixlore.dev> <587965.patch.e892a93b8fd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587965#discussion_r4574611138
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261114162333.LLFV8XXX795uOzt3JnKyQoAim_RFmdL7pZe6qR53z2o@z>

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

I *highly* dislike this. This bpf program's check should be the existence of the PT_INTERP_ORIGIN section; a binary that relies on this bpf program being loaded should set PT_INTERP to `/nonexistent/needs/bpf/program/installed` or similar to make sure it produces an error on invalid systems instead of looking for `./$ORIGIN/lib64/...`.
