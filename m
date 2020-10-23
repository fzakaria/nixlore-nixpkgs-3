From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zswap: loading modules to late
Date: Fri, 23 Oct 2020 11:37:34 +0000
Message-ID: <44901.c715288540@nixpkgs.nixlore.dev>
In-Reply-To: <44901@nixpkgs.nixlore.dev>
References: <44901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44901#issuecomment-715288540
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lunik1 the way forward would be a PR to either:
1. on nixos:
    a. include `zbud`, `z3fold` and `zsmalloc` in the kernel (not as a module)
    b. make a `systemd-swap` based module
2. on upstream kernel:
    a. fix the 'bug' that modules that aren't necessary for booting are still loaded as early as possible without a reasonable retry policy (e.g..: after initrd is available)

I've set up a kernel override for all of my machines and since i'm recompiling a few custom packages it doesn't really add a lot of overhead for me. i have no time to investigate this, but `1.b` seems the most reasonable solution.
