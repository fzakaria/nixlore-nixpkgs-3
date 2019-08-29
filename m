From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-networkd: Generated network configuration breaks resolved DBus API
Date: Thu, 29 Aug 2019 13:47:39 +0000
Message-ID: <18962.c526193023@nixpkgs.nixlore.dev>
In-Reply-To: <18962@nixpkgs.nixlore.dev>
References: <18962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18962#issuecomment-526193023
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am in favor of introducing the `allowInterfaces` option but only if we also implement it for the scripted backend such that it  then only touch the interfaces listed in `allowInterfaces`.    This would allow people to run multiple network management tools side by side that don't interfere.    E.g. we're thinking of enabling the `systemd-networkd.service` to manage `nixos-container` networking even in the case scripted networking is enabled, but that must mean that scripted networking (and systemd networking) ignores any interfaces it wan't explicitly configured to manage.   Hence I think the `allowInterfaces` option is the most elegant solution here.

A more controversial option:

default `networking.useDHCP = false;`   and have `nixos-generate-config`  generate a `hardware-configuration.nix` with a list of  interfaces that should be managed by the `networking` system during install and have that set `networking.interfaces.<name>.useDHCP = true;`.  That way we know explicitly what parts are managed by `networking` at what parts aren't
