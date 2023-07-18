From: "WillPower3309" <WillPower3309@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` with Gentoo-like use-flags
Date: Tue, 18 Jul 2023 01:04:56 +0000
Message-ID: <56227.c1639119386@nixpkgs.nixlore.dev>
In-Reply-To: <56227@nixpkgs.nixlore.dev>
References: <56227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56227#issuecomment-1639119386
X-GitHub-Login: WillPower3309
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Eh, I'm not dead, it's just that I got so much pushback on my changes that I found it much easier to push a tiny minimal thing useful for other not-use-flags things, describe the rest, and hope other people reimplement it. I tried pushing use-flags into master since at least 2015, and the best I could get in was `pkgs/top-level/config.nix`... Which, while nice, is still inferior to splicing-callPackages. But, yes, splicing is not particularly compatible with "traditional" overrides and overlays. Which is sad. On the other hand, today I ran `nix-env -qaP -f . --out-path` on Nixpkgs and it took >24G of memory to evaluate 😱 SLNOS switched to splicing in 2019, and it takes at least 2x less memory to evaluate now (in fact, I didn't know Nixpkgs took that much before today, since I wasn't using Nixpkgs much for a while).
> 
> So, if you are working on this without me, Thank You! Please, continue.
> I do plan to return to this eventually, I think, because I now have some projects that would benefit from using more vanilla Nixpkgs with public build caches and such.
> 
> In other news, "wait for it to be implemented by others" also worked in a bit ironic way for #49862. Unfortunately the actual thing I wanted it for is still not implemented in master 5 years later, and having it in SLNOS and not having in NixOS is really annoying, so I updated it today to hopefully reach a compromise there. Wink-wink, it would be nice if somebody looked at it and eventually merged it.
> 
> Reviving of #75389 would probably be next.
> 

Not at all relevant to the PR, but have you thought of making SLNOS public, and usable as a nix flake import? If it's still the same structure as NixOS users should be able to replace the nixpkgs input with the SLNOS one to use SLNOS.
