From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: Harden(ed) NixOS
Date: Thu, 31 Dec 2015 01:59:44 +0000
Message-ID: <7220.c168109813@nixpkgs.nixlore.dev>
In-Reply-To: <7220@nixpkgs.nixlore.dev>
References: <7220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7220#issuecomment-168109813
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks great! Thanks for getting back up to speed on this. It's helpful to know other people are willing to put elbow grease to it. :)

Few points:
- The naming will need improvements, yes - I hate bikeshedding, but generally we go for camelCase I think. IMO, I say rather than `noHardening_XXX`, you have `hardenWithXXX`, `hardenedXXX` instead - so just invert the naming a bit, which I think flows a little better.
- I wonder about using `NIX_CFLAGS` still, because thinking about it more, it might introduce warnings. If you pass `-z relro` to GCC when it's not linking does it warn for example? Some of these are unavoidable, and this isn't a big deal, I was just wondering if you potentially ran into anything like this.
- I'd suggest that, regardless of what position on defaults we take, we continue to audit the package list and curate it a bit while we're at it if we have time. Certain packages can definitely be hardened even further beyond whatever defaults we choose, and it may be a good idea to do that. For example, I'd willingly trade some performance to know that OpenVPN (with its jillions of lines of code) has extra protections or something like that. Ultimately we'd have to talk to maintainers, but yes.

Probably more off the top of my head. I can also push any preliminary work to the `nixos/hardened` branch over time to test things as we merge it into staging.
