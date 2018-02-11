From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.maintainers: maintainer is now a set
Date: Sun, 11 Feb 2018 14:32:55 +0000
Message-ID: <34842.c364755855@nixpkgs.nixlore.dev>
In-Reply-To: <34842@nixpkgs.nixlore.dev>
References: <34842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34842#issuecomment-364755855
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 - https://github.com/NixOS/hydra/blob/62c6cca937859ce02e74ed78c2d6fe420d7d8387/src/lib/Hydra/Helper/CatalystUtils.pm#L293
 - https://github.com/NixOS/nixpkgs/pull/31739#issuecomment-344921885
 
> This seems overly complicated to me. Why do we need that all that funky _structuredMaintainers and ... business? I would just change lib/maintainers.nix to return a attrset of attrsets.

```
2017-11-16 13:51:55     gchristensen    I propose we make a branch where we just do it, create a jobset to see just how it breaks hydra and then see what we do
2017-11-16 13:51:56     niksnut fixing hydra will take 5 minutes
2017-11-16 13:51:57     MoreTea cool.
2017-11-16 13:52:26     gchristensen    or maybe niksnut knows how it breaks hydra and knows it won't be so terrible for people who use it
2017-11-16 13:52:41     niksnut I think it will just ignore it
2017-11-16 13:52:46     MoreTea clever pointed me to where it's actually used.
2017-11-16 13:52:47     gchristensen    perfect!
2017-11-16 13:53:02     MoreTea So I'll create two PR's then, one for the update of lib/maintainers.nix, and one for hydra ;)
2017-11-16 13:53:04     MoreTea thanks!
2017-11-16 13:54:18     niksnut MoreTea: I can fix hydra, it's probably a lot easier for me
2017-11-16 13:54:29     niksnut unless you want to do some C++ hacking
```
