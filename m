From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: attribute 'linuxPackages_testing_bcachefs' missing
Date: Mon, 09 Jul 2018 15:34:16 +0000
Message-ID: <43253.c403521212@nixpkgs.nixlore.dev>
In-Reply-To: <43253@nixpkgs.nixlore.dev>
References: <43253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43253#issuecomment-403521212
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like you're right, `linux_testing_bcachefs` [was removed](https://github.com/NixOS/nixpkgs/commit/298e170b36b79f4c6b19816a7abbf8392a490840#diff-036410e9211b4336186fc613f7200b12L13569).

It looks like [it's still in unstable](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix), even on master.

I don't know if this was justified or an overzealous bit of cleanup. After all, it's a 4.15 kernel.

If you have everything setup to try with a git checkout, could you cherry-pick [this partial revert](https://github.com/NixOS/nixpkgs/pull/43257) to verify?
