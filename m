From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kodi dont react to xbox controller after update to 17.03
Date: Thu, 05 Oct 2017 04:35:41 +0000
Message-ID: <25490.c334356492@nixpkgs.nixlore.dev>
In-Reply-To: <25490@nixpkgs.nixlore.dev>
References: <25490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25490#issuecomment-334356492
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok so I just found the time to test it outside of nixos with a fresh fedora 26 installation.

I had no luck with it too. It seems that either xboxdrv itstelf or my xbox rfid dongle thing is not supported by kodi anymore somehow.

its pretty straight forward:

xboxdrv --mimic-xpad shows all events and makes it availible to the system. this package is pretty old (2015 last update) there are no new regressions.

I don't see button events in the debug log of kodi 17, it just pretents that nothing happens. (I even tested it started as root)

When I pin back the repositories for fedora 24 (for some dependencies) and rpmfusion 24 where the last kodi 16.x version is availible and I install that, the controller just works out of the box (with xboxdrv running)

So for me it seems that the kodi team removed support for wireless xbox360 controllers for good or xboxdrv / xpad driver support at all.

As far as I understand this kodi joystick plugin thing is installed when this joystick configuration dialog is in the settings, and that I see in fedora and nixos.

So its not fixable except with patches upstream that ignores aparently all xboxdrv / xpad devices in the system.

So you can close this, cause thats a upstream distro independend bug, I am aperently the only person on the planet that uses a xbox controller + linux + kodi. Thought one advantage with opensource is no planed obsoleszenz but apperently I am supposed to throw that controller in the trash and buy a steam controller if I ever want to upgrade kodi in my live again. (steam controller seems to be also no out of the box support, I guess they just have bad linux support in general)

I just looked at my usbdongle, I am not 100% shure if I bought it from ebay or from a onlineshop, but at least the printed vendor label is microsoft, so again I am not 100% shure, but it seems that its the official microsoft xbox-wireless pc adapter.

So as far as I can tell the kodi team made xbox 360 wireloss controller under linux incompatible with their software, and that with a project that called themself xbox media center a few months ago, the irony.

On top of that I tried to register in their forum which failed somehow and now their forum is randomly up or down for days or weeks.

This project drives me nuts, if they had a competitor worth mentioning I would have switched away for good, but sadly there is no (real) alternative.
