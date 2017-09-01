From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos: add the strongswan-swanctl service
Date: Fri, 01 Sep 2017 10:16:15 +0000
Message-ID: <27958.c326544996@nixpkgs.nixlore.dev>
In-Reply-To: <27958@nixpkgs.nixlore.dev>
References: <27958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27958#issuecomment-326544996
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin yes I think it makes sense to eventually deprecate the old current strongswan module in favor of this one.

However since both modules use very different implementations with their own configuration files (the old module uses the [ipsec](https://github.com/LumiGuide/nixpkgs/blob/cc9284b25ea744ff488868ab137f427ed9465019/nixos/modules/services/networking/strongswan.nix#L128) executable with an [ipsec.conf](https://wiki.strongswan.org/projects/strongswan/wiki/ConnSection) based configuraton and the new module uses [charon-systemd and swanctl](https://github.com/LumiGuide/nixpkgs/blob/cc9284b25ea744ff488868ab137f427ed9465019/nixos/modules/services/networking/strongswan-swanctl/module.nix#L71) with a [swanctl.conf](https://wiki.strongswan.org/projects/strongswan/wiki/Swanctlconf) based configuration), requiring users to upgrade from old to new should not be taken lightly (I went to the process and it's not trivial).

So I propose the following process:

1. Have both modules for 17.09.
2. Deprecate the old in 18.03 (by issuing a warning when you enable it).
3. Remove the old in 18.09 or possibly even later.

An alternative is to only deprecate the old when the strongSwan project decides to deprecate it. (Currently both ipsec and swanctl are fully supported).
