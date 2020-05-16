From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/transmission: Require encryption by default
Date: Sat, 16 May 2020 08:02:52 +0000
Message-ID: <87920.c629606273@nixpkgs.nixlore.dev>
In-Reply-To: <87920@nixpkgs.nixlore.dev>
References: <87920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87920#issuecomment-629606273
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I'm a transmission user and I checked what's currently my `encryption` value in my live `settings.json` and it's `1` which seems like upstream's default:

https://github.com/transmission/transmission/wiki/Editing-Configuration-Files#misc

This default makes sense to me. Why should we enforce encryption? BTW, this module is written so badly that it needs a thorough rewrite. The reason is that it's setting other defaults to the `settings.json` which are impossible to overwrite without almost rewriting the module in your own `configuration.nix` entirely. Your change just adds such an impossible to override settings value to the list.

I once tried to enable my self overriding such a default in https://github.com/NixOS/nixpkgs/pull/76552 but I closed it in favor of a better PR which I don't have time yet to write because I need to write an RFC for declarative systemd-tmpfiles management, per https://discourse.nixos.org/t/nixpkgs-policy-as-for-systemd-prestart-setup-scripts-vs-systemd-tmpfiles/5839 . Also, the settings of the default and the user's need to be merged somehow, probably with the `//` operator...

Other issue (I haven't opened it but I noted it to myself) with the module, is that passwords are impossible to set in a manner that doesn't put them world readable in the store. That's because the preStart script is hardcoded and the settingsFile is written to the store unconditionally:

https://github.com/NixOS/nixpkgs/blob/fc0390590261eb9a148e13ab424e5b097757b4e9/nixos/modules/services/torrent/transmission.nix#L15-L30

Anyway, I'm sorry but I vote against your change, not only because it's a change to upstream's which I think was set like that for a good reason, but also because the module can't handle overrides to the defaults by the user.
