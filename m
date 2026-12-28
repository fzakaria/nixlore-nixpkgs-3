From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: handle ide diskInterface properly
Date: Mon, 28 Dec 2026 06:20:30 +0000
Message-ID: <605056.c8141355930@nixpkgs.nixlore.dev>
In-Reply-To: <605056@nixpkgs.nixlore.dev>
References: <605056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605056#issuecomment-8141355930
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I hit this same bug recently and started fixing it, but then found that qemu aarch64 has no built-in ide bus, and so ended up adding ahci support instead in #607912.
> > Does ahci work for your usecase too? If so, maybe we can drop this ide enum value (I have a draft in #607942) since it's been broken since 2019 anyway.
> 
> AHCI seems to work as well but why not keep both, it's quite straightforward.

The diff is small, but leaving ide in has an ongoing cost.

Supporting it means adding an x86-only VM test and handling aarch64 somehow, and every extra option in qemu-vm.nix adds work for future PRs and refactors. As [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package) and [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#a-reviewer-requested-a-bunch-of-insubstantial-changes) note, code in nixpkgs has to be maintained for years, so we try not to keep things around without users.

Nothing in nixpkgs uses ide as far as I can tell. Since ahci works for you too, dropping ide in #607942 and using ahci from #607912 is a better fit for nixpkgs. Do you know of anything that specifically needs ide?
