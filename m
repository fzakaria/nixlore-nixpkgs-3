From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Flatpak updates
Date: Wed, 31 Jul 2019 11:34:33 +0000
Message-ID: <65291.c516811252@nixpkgs.nixlore.dev>
In-Reply-To: <65291@nixpkgs.nixlore.dev>
References: <65291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65291#issuecomment-516811252
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After re-adding `fix-1592.patch` the ostree tests only fail with `FAIL: libostree/test-config.sh.test`.

Running `nix run -f . gnome-desktop-testing ostree -c gnome-desktop-testing-runner -d $(nix-build -A ostree.installedTests --no-out-link)/share libostree/test-config.sh.test` pointed me out that the https://github.com/ostreedev/ostree/issues/1592 crept out to more test cases, hopefully this fixes it.

**Edit:** Yeah, `nix-build '<nixpkgs/nixos/tests/ostree.nix>'` now passes.
