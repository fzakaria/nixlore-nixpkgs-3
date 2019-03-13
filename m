From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` married to NixOS
Date: Wed, 13 Mar 2019 15:56:14 +0000
Message-ID: <57123.c472484868@nixpkgs.nixlore.dev>
In-Reply-To: <57123@nixpkgs.nixlore.dev>
References: <57123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57123#issuecomment-472484868
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, please don't re-introduce that option. I'm glad it is gone.

By reintroducing it we can deprecate it the same way NixOS does it. I don't like the idea of removing it without deprecating it first. Sure, it wasn't documented but I used it. I'm sure other people still do too. A warning describing what to do is much nicer than a evaluation failure.

See the freshly amended last commit.

> I also notice there's an `rPackageOverrides` now which I don't want either (or did I misread the patch?).

In what sense "now"? That option de-facto exists in `config` on master, I simply made the new module system aware of it.

TBH, I would prefer to not deprecate too much too soon as the more I play with this, the more I think that `overlays` themselves should be made a part of `config` (for several reasons, for instance: by adding them there we get `addErrorContext` for their values for free, which is super awesome, try making a type error in the checked part of `config` on this branch, the errors are very nice, IMHO; moreover, the type of `overlays` itself can be simplified as you don't need the `self` argument inside `config` as it gets the `pkgs` argument anyway). So, I wouldn't rush to deprecate random `config` options before the things this makes possible are well-understood.
