From: "woehr" <woehr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add crosstool-ng package
Date: Thu, 26 Mar 2015 20:17:27 +0000
Message-ID: <6952.c86697792@nixpkgs.nixlore.dev>
In-Reply-To: <6952@nixpkgs.nixlore.dev>
References: <6952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6952#issuecomment-86697792
X-GitHub-Login: woehr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 26 March 2015 at 13:43, Bjørn Forsman notifications@github.com wrote:

> Cool. I like crosstool-NG. I don't think anyone has packaged it before, in
> any package system :-)
> 
> It looks to me like ct-ng isn't fully wrapped. Is that intended? You don't
> want it to be installable/useable directly with nix-env -i crosstool-ng?
> 
> I had intended to allow it to be usable with nix-env. It can be installed
> although I've now realized I don't think I ever built a toolchain with it
> in that manner (which I'll try doing tonight). What do you mean when you
> say it isn't fully wrapped?
> 
> IMHO, it'd be nice to split this PR in two commits. One that adds
> crosstool-ng and another that adds the toolchains. Well, at least if ct-ng
> is supposed to be installable by itself. If not, I understand the
> one-commit approach.
> 
> I'm more than happy to split the PR.
> 
> I originally thought of crosstool-NG as something quite foreign (or
> incompatible) with nix, so to see that you build toolchains with it, in
> nix, was a bit of a surprise. Now that I've thought about it, it makes more
> sense: If you have gotten so far as to create a good toolchain, you'd
> probably want it to be documented and repeatable (i.e. build it with nix).
> 
> I'm less sure about the usefulness of the predefined crosstool-NG
> toolchains. It seems to me that there are so many ways to build the
> toolchains (configuration variations) that the current set is rather
> arbitrary...
> 
> It is rather arbitrary. For myself I just wanted an armv7 toolchain but
> could see the others being useful. For the three included, I chose the Arch
> Linux Arm configurations because (I believe) they're fairly heavily used
> and very likely to be better than anything I could come up with myself.

I found them at http://archlinuxarm.org/developers/distcc-cross-compiling
