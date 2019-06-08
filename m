From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/fail2ban: Make default settings optional/changable
Date: Sat, 08 Jun 2019 18:54:33 +0000
Message-ID: <62734.c500151180@nixpkgs.nixlore.dev>
In-Reply-To: <62734@nixpkgs.nixlore.dev>
References: <62734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62734#issuecomment-500151180
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
> jails.DEFAULT = lib.mkForce ''
> ```
Ah, that sounds like it could be what I was looking for, thanks!

> `extraConfig` is IMHO not a good idea since you'll loose the entire merging  capabilities you currently have which means that you can't remove or  override jails defined by other modules.
>
>I think we could introduce some kind of `recommendedJailDefaults` which defaults to true, similar too the "recommended" options in the nginx module.

I think I was too vague, let me rephrase it.
What I meant was to keep the current setup with separate jails options with custom names, but to have `services.fail2ban.jails` function more like `users.users` with sub-options for the specific jail options (defaulting to the recommended settings for DEFAULT and to something like `null` for the other jails) instead of just one string for each jail.

I just don't know how many options there are, so I figured that, in addition to said option mapping, a `services.fail2ban.jails.<...>.extraConfig` to put any unmapped options in would be the easiest thing to do here. How much effort all of that would take to cleanly implement is something I haven't looked to deeply yet either.

Your `recommandedJailDefaults` option sounds acceptable as well though.
