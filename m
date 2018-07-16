From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] Deprecate packageOverrides
Date: Mon, 16 Jul 2018 07:49:41 +0000
Message-ID: <43560.c405171068@nixpkgs.nixlore.dev>
In-Reply-To: <43560@nixpkgs.nixlore.dev>
References: <43560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43560#issuecomment-405171068
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(disadvantages of packageOverrides copied from my original description in #43266)

- Learning/documentation overhead. We have 3 distinct things with the word override in them: `packageOverrides`, `pkg.override` introduced by `callPackage`, and `pkg.overrideAttrs` introduced by `stdenv.mkDerivation`. This is very confusing to beginners (it was to me as well, and we didn't have overlays at the time). Additionally, `packageOverrides` shares a space with overlays while being less powerful.
- Unwieldy composition. I seem to recall there being some trick involving something like `self: let super = self.pkgs;` to get an approximation of what overlays provide, but it inrtoduces a fixpoint in each layer AFAIU. I personally don't know exactly how this works, but overlays are pretty clear in this respect.

To elaborate on the former, we constantly have new users coming in and being confused by `packageOverrides`. Typically this is because experienced users of nixpkgs are still using them and recommend using `packageOverrides` to solve some problem, even if the new user is already familiar with overlays. This creates the mostly false impression that `packageOverrides` is something they need to know about (when it's actually just a less powerful version of overlays and overlays are more worth knowing about). I enjoy helping people with nixpkgs, but not so much having the same stumbling blocks every time (and the nix ecosystem unfortunately has its fair share of these), which is why I want to remove this one.

As far as the warning is concerned: so move what I wrote into a subsection of the overlays chapter and link to that in the warning? Personally I'd prefer not to go through the layer of indirection of opening my browser, but it's not a hill I'll die on. As for whether the warning should be there at all, I'd consider it polite to let users know (but keep them working) in 18.09 before removing it in 19.03 or something like that.
