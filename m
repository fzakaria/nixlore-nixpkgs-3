From: "samdoshi" <samdoshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide regulatory.db info via /lib/firmware when supported
Date: Wed, 15 May 2019 10:46:47 +0000
Message-ID: <57053.c492604130@nixpkgs.nixlore.dev>
In-Reply-To: <57053@nixpkgs.nixlore.dev>
References: <57053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57053#issuecomment-492604130
X-GitHub-Login: samdoshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @edolstra

Setting the following gives me the correct wifi config (check with `iw reg get`):
```
hardware.firmware = with pkgs; [ wireless-regdb ];
boot.extraModprobeConfig = ''
  options cfg80211 ieee80211_regdom="GB"
'';
```
Looking through the documents on:

https://wireless.wiki.kernel.org/en/developers/regulatory
https://wireless.wiki.kernel.org/en/developers/regulatory/crda

It seems to be a bit of a mess.... `ieee80211_regdom` is an 'old' option, but NetworkManager has no support for setting the reg domain.

I think having a module (`hardware.wirelessRegulatoryDomain`?) might be a very good idea, and such an option should be added to`nixos-generate-config`.

ArchLinux deals with it by using a custom `udev` rule to run `iw` when `cfg80211` is loaded ([source][al]).

[al]: https://git.archlinux.org/svntogit/packages.git/tree/trunk/PKGBUILD?h=packages/crda

Another idea would be to added a `networking.wireless.networks.<name>.country` option, though that doesn't fix NetworkManager.
