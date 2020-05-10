From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/confinement: add i18n glibcLocales to confined services
Date: Sun, 10 May 2020 12:12:04 +0000
Message-ID: <87484.r408735696@nixpkgs.nixlore.dev>
In-Reply-To: <87484@nixpkgs.nixlore.dev>
References: <87484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87484#pullrequestreview-408735696
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks a lot for your contribution.

However, I'm personally not in favour of this, since at least I tend towards having *only* the Nix runtime closure available and be *explicit* about the additional paths required.

That said, we already had requests to include more stuff into the chroot by default already, which is for example why the `fullUnit` option [came to be](https://github.com/NixOS/nixpkgs/commit/9e9af4f9c076f382bc40821551beaeb68ca071cd). While `glibcLocales` isn't something I'd consider very critical - compared to such things like secrets passed via environment - I'd still opt for being as minimal as possible. My original implementation even had `binSh` set to `null` and `mode` to `chroot-only`, but since most people would probably prefer things to "mostly just work" by enabling `confinement`, they're set to "reasonable" defaults.

Which brings me back to `glibcLocales`: If we really want to include them by default, we really should make it possible to easily override it and also make it clear with a changelog entry that it's now included by default.

So with this change then we'd now have three options to set for the most restrictive confinement:

```nix
{ lib, ... }:

{
  systemd.services.foo.confinement = {
    binSh = null;
    packages = lib.mkForce [];
    mode = "chroot-only";
  };
}
```

As you can probably see, the amount of options you need to take care are increasing, but if it makes things less painful for people while also not annoying people wanting more restrictive settings **too much**, I'm somewhat okay with it. Needing to go the `mkForce []` route on `packages` can also be used in a backwards-compatible way, so at least for my deployments it's just a matter of adding it everywhere without breaking existing deployments.
