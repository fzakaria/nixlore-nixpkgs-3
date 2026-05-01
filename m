From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages mismatch
Date: Fri, 01 May 2026 01:21:31 +0000
Message-ID: <36318.c4357260518@nixpkgs.nixlore.dev>
In-Reply-To: <36318@nixpkgs.nixlore.dev>
References: <36318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36318#issuecomment-4357260518
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reproducer here is no longer applicable: `pkgs.linuxPackages_copperhead_hardened` was removed from nixpkgs years ago, so the original setup can't be reconstructed.

The underlying design has also stabilised. Each per-kernel package set in `pkgs/top-level/linux-kernels.nix` is built in a scope that re-binds `kernel` to its own kernel (see `kernel = kernel_` around the top of the function), so packages built from kernel sources -- including `x86_energy_perf_policy` (`pkgs/os-specific/linux/x86_energy_perf_policy/default.nix`) which now takes `kernel` as a callPackage input and uses `kernel.version`/`kernel.src` directly -- automatically match the kernel for that set. `linuxPackages_<x>.x86_energy_perf_policy` is therefore guaranteed to match `linuxPackages_<x>.kernel`.

What does *not* track `boot.kernelPackages` is the top-level alias `pkgs.x86_energy_perf_policy`, which is re-exported from the default `linuxPackages` in `all-packages.nix`. That's a structural constraint of how `pkgs` is constructed (it has to exist before NixOS config evaluates), not a fixable bug. The right way to consume kernel-version-matching tools from NixOS config is `config.boot.kernelPackages.x86_energy_perf_policy`, which is essentially the workaround the original poster found -- without needing `packageOverrides`.

Closing as stale; please reopen with a current reproducer if a real mismatch surfaces.
