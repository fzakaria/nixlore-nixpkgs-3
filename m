From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` with Gentoo-like use-flags
Date: Thu, 14 Dec 2023 15:10:57 +0000
Message-ID: <56227.c1856028302@nixpkgs.nixlore.dev>
In-Reply-To: <56227@nixpkgs.nixlore.dev>
References: <56227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56227#issuecomment-1856028302
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Eh, I'm not dead, it's just that I got so much pushback on my changes that I found it much easier to push a tiny minimal thing useful for other not-use-flags things, describe the rest, and hope other people reimplement it. I tried pushing use-flags into master since at least 2015, and the best I could get in was `pkgs/top-level/config.nix`... Which, while nice, is still inferior to splicing-callPackages. But, yes, splicing is not particularly compatible with "traditional" overrides and overlays. Which is sad. On the other hand, today I ran `nix-env -qaP -f . --out-path` on Nixpkgs and it took >24G of memory to evaluate 😱 SLNOS switched to splicing in 2019, and it takes at least 2x less memory to evaluate now (in fact, I didn't know Nixpkgs took that much before today, since I wasn't using Nixpkgs much for a while). So, if you are working on this without me, Thank You! Please, continue. I do plan to return to this eventually, I think, because I now have some projects that would benefit from using more vanilla Nixpkgs with public build caches and such. In other news, "wait for it to be implemented by others" also worked in a bit ironic way for #49862. Unfortunately the actual thing I wanted it for is still not implemented in master 5 years later, and having it in SLNOS and not having in NixOS is really annoying, so I updated it today to hopefully reach a compromise there. Wink-wink, it would be nice if somebody looked at it and eventually merged it. Reviving of #75389 would probably be next.

I think, personally, use-flags would be extremely useful, so I look forward to this being potentially revived in the future.
