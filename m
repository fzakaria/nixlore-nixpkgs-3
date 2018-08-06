From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: depending on derivation (built with Meson): derivation not added to PKG_CONFIG_PATH; derivation's own PKG_CONFIG_PATH not inherited
Date: Mon, 06 Aug 2018 16:18:33 +0000
Message-ID: <44515.c410764659@nixpkgs.nixlore.dev>
In-Reply-To: <44515@nixpkgs.nixlore.dev>
References: <44515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44515#issuecomment-410764659
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh, I see.

I'm unfamiliar with 'sandbox' ... until now I have been assuming that if it builds using `nix-build` or inside a `nix-shell --pure` (both building and testing cleanly on my machine - for output from another machine, see [travis build](https://travis-ci.org/siriobalmelli/nonlibc)) then things are kosher.

Unfortunately, no mentions of 'sandbox' in `man nix-build` or `man nix-shell` or `nix --help | grep sandbox` ... while the [nixos manual](https://nixos.org/nixos/manual/index.html) only uses the term once in the context of `nixos-rebuild` which does not apply here.

... how do I replicate "sandbox" on my system so I can test that it will build there?
Is there an indication of when are things built "sandboxed" and when are they build "normally" (aka: Travis or any machine I have with Nix installed)?

re: `patchShebangs` ... I see it mentioned [here](https://nixos.wiki/wiki/Nixpkgs/Create_and_debug_packages) ... am I expected to explicitly run it on any script that the build will call, in this case `util/test_fnvsum.py`?
