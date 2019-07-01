From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden_rs: init at 1.8.0
Date: Mon, 01 Jul 2019 01:52:49 +0000
Message-ID: <55413.c507089209@nixpkgs.nixlore.dev>
In-Reply-To: <55413@nixpkgs.nixlore.dev>
References: <55413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55413#issuecomment-507089209
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin The RFC doesn't disallow making things backwards-compatible, in fact I wrote a section on that: https://github.com/Infinisil/rfcs/blob/config-option/rfcs/0042-config-option.md#backwards-compatibility-for-configuration-settings.

And in any case, modules that have options that depend on the package version are bad because the NixOS manual is rather static. You can't have options show up/disappear when you change a package version. So this means even when you e.g. have an older version of the package supporting older settings, they won't show up in the NixOS manual.

> Therefore in my opinion we should be adding each and every possible option to our modules

This is what happens when people do this: https://nixos.org/nixos/options.html#i2pd. And then look at how much maintenance this requires: https://github.com/NixOS/nixpkgs/commits/master/nixos/modules/services/networking/i2pd.nix (this is a great example actually). This includes:
- Updating options for new versions
- Fixing bugs
- Updating defaults
- Fixing docs

I don't wanna know how many such cases were missed during the updates to this module, but I bet it's not zero. And i2pd is a more popular module that has some people using it. With less popular modules, maintenance becomes near-impossible. Even worse with packages that often change their config.

I certainly don't have the time to maintain our 1000 or however many services we have to always have all options be the most up to date (or even working across multiple versions). Sure it would be nice to have all options of every service ever neatly documented in a single uniform place, but that's just not possible with the small amount of people that work on nixpkgs.

What we *can* do is keep a small set of most important options up-to-date and make sure those are working well. See also the comment I just posted in the RFC: https://github.com/NixOS/rfcs/pull/42#issuecomment-507083505
