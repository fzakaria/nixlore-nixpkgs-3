From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Impossible to easily upgrade NixOS from <=17.09 to 18.09
Date: Wed, 04 Dec 2019 23:15:26 +0000
Message-ID: <46387.c561885067@nixpkgs.nixlore.dev>
In-Reply-To: <46387@nixpkgs.nixlore.dev>
References: <46387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46387#issuecomment-561885067
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was on an old 18.03 system with Nix 1.11. I browsed around Hydra to find [the latest Nix build ](https://hydra.nixos.org/build/107540725#tabs-details) from the nixos-unstable channel, and ran
```
nix-store -r /nix/store/sm740vh74gh7r8ww6q3wf067xkq1nb64-nix-2.3.1
sudo PATH="/nix/store/sm740vh74gh7r8ww6q3wf067xkq1nb64-nix-2.3.1/bin:$PATH" _NIXOS_REBUILD_REEXEC=1 nixos-rebuild boot
```
Maybe `nixos-rebuild --with-nix=<path>` should be an option.
