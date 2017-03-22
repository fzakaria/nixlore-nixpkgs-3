From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Travis PR builds get killed in nix-instantiate of `eval-release.nix` while building nixpkgs-tarball-17.09pre1234.abcdef.drv
Date: Wed, 22 Mar 2017 22:41:58 +0000
Message-ID: <24200.c288562351@nixpkgs.nixlore.dev>
In-Reply-To: <24200@nixpkgs.nixlore.dev>
References: <24200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24200#issuecomment-288562351
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can disable "nixpkgs-tarball" in .travis.yml. Usually, it works because the tarball is already in the binary cache. We wanted it in there to make sure no prs are breaking/modifying the taball (usually they don't touch it though). It will always fail when [nixpkgs:trunk:tarball](https://hydra.nixos.org/job/nixpkgs/trunk/tarball) fails (or is pending) on master.
