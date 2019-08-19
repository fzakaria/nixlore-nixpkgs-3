From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starship: 0.10.1 -> 0.12.0
Date: Mon, 19 Aug 2019 23:22:49 +0000
Message-ID: <66947.c522791036@nixpkgs.nixlore.dev>
In-Reply-To: <66947@nixpkgs.nixlore.dev>
References: <66947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66947#issuecomment-522791036
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> or when building with sandboxing (due to /etc not being available).

That's weird. I'm pretty sure I have sandboxing (it's been enabled by default for a while, right?).

➜ nix run nixpkgs.nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.67, NixOS, 19.03.173310.35841f87afa (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(bbigras): `"home-manager-19.03, unstable-19.09pre188690.8746c77a383"`
 - channels(root): `"nixos-19.03.173310.35841f87afa"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

I'm the one who set `/etc` in that test. It was using `/usr` before and didn't work for me.
I modified the test to list all directories in `/` and I saw:
- /dev
- /etc
- /nix
- /build
- /tmp
- /bin
- /proc

Is there something wrong on my side?
