From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Flatpak updates
Date: Wed, 31 Jul 2019 11:53:50 +0000
Message-ID: <65291.c516816548@nixpkgs.nixlore.dev>
In-Reply-To: <65291@nixpkgs.nixlore.dev>
References: <65291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65291#issuecomment-516816548
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After re-adding `fix-1592.patch` the ostree tests only fail with `FAIL: libostree/test-config.sh.test`.
>
> Running `nix run -f . gnome-desktop-testing ostree -c gnome-desktop-testing-runner -d $(nix-build -A ostree.installedTests --no-out-link)/share libostree/test-config.sh.test` pointed me out that the [ostreedev/ostree#1592](https://github.com/ostreedev/ostree/issues/1592) crept out to more test cases, hopefully this fixes it.
>
> **Edit:** Yeah, `nix-build '<nixpkgs/nixos/tests/ostree.nix>'` now passes.

Yeah, I got up to the point of
> After re-adding fix-1592.patch the ostree tests only fail with FAIL: libostree/test-config.sh.test.

and gave up :smile:

Good to see they're "fixed". Any ideas on how there could be a change upstream so we don't have to keep this patch?
