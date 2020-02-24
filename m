From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ostree: 2019.6 -> 2020.2
Date: Mon, 24 Feb 2020 19:56:41 +0000
Message-ID: <80837.c590519789@nixpkgs.nixlore.dev>
In-Reply-To: <80837@nixpkgs.nixlore.dev>
References: <80837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80837#issuecomment-590519789
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still not sure why are the NixOS tests timing out (and not being killed by the gnome-desktop-testing-runner) but they pass when ran in user profile:

```
env TEST_SKIP_CLEANUP=1 OT_TESTS_DEBUG=1 nix --option experimental-features nix-command  run -f . gnome-desktop-testing ostree -c gnome-desktop-testing-runner -d $(nix-build -A ostree.installedTests --no-out-link)/share -t 1800
```
