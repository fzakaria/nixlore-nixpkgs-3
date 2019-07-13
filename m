From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ili2c: init at 5.0.0
Date: Sat, 13 Jul 2019 14:19:36 +0000
Message-ID: <56893.c511125666@nixpkgs.nixlore.dev>
In-Reply-To: <56893@nixpkgs.nixlore.dev>
References: <56893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56893#issuecomment-511125666
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @das-g Are you able to continue with this PR?

I think I can, though I'm not sure whether I _should_ continue and if so, _how_.

---

> ###### cross-release building broken
> 
> When built on a NixOS 18.03 system, running the result currently fails. I suspect that's due to #54278. When this change is applied on the `release-18.09` branch (currently [95fed28](https://github.com/NixOS/nixpkgs/commit/95fed28ac372c61eb83c87ad97c24b0f957827bf)) the resulting build result seems to work fine.

On 19.03, this doesn't seem to be an issue anymore. :+1:

---

Can someone comment on these two questions?

> ###### Does this even belong here?
> 
> I'm not sure whether this software has a wide enough audience to be included in NixPkgs, or whether it should (for now) live in an overlay or in [NUR](https://github.com/nix-community/NUR).
> ###### Does this belong there?
> 
> "misc." categories always have the tendency to grow uncontrollably. Maybe it's time for a GIS subfolder in the pkgs tree?

---

If the answer to both is "yes" (i.e., it _does_ belong in NixPkgs and _should_ be in `pkgs/tools/misc/`), how should I proceed? Upstream has released Version 5.0.0, but I guess NixPkgs could upgrade to that in a later PR. Should I rebase on current nixpkgs `master`? What else needs to be done?
