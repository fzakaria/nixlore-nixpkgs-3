From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libffi stopped working recently on nixos-rebuild
Date: Mon, 17 Dec 2018 22:51:41 +0000
Message-ID: <52283.c448029278@nixpkgs.nixlore.dev>
In-Reply-To: <52283@nixpkgs.nixlore.dev>
References: <52283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52283#issuecomment-448029278
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice work! I suspect that libbfd is hardcoded into clang somewhere. For whatever reason it does not pick up the right location though.

> Isn't nixos-unstable supposed to receive updates from master only after the build succeeds on hydra?

This is true for certain things that are blocking jobs (or dependencies of those jobs). They are listed here:

https://hydra.nixos.org/job/nixos/trunk-combined/tested#tabs-constituents

but right now we don't have gnustep or unar in any of these.
