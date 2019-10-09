From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: add systemd-importd
Date: Wed, 09 Oct 2019 23:09:35 +0000
Message-ID: <70352.c540244351@nixpkgs.nixlore.dev>
In-Reply-To: <70352@nixpkgs.nixlore.dev>
References: <70352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70352#issuecomment-540244351
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it feasible to have those additional binaries in another output without increasing the closure of the out output?

I'm afraid that it might become difficult marrying both parts together. I will look into it though.

>  another systemd package that carries all the extra bloat that most/many users do not care about.

You do realize that the current state is shipping not working bloat (at least `machinectl`) in the normal package? Of course having finer control over what to build and whatnot is good, but the user gets __bloat+regressions__ right now (of which at least the regressions shall go IMO). Maybe a general decision should be made on how to deal with `systemd`, IMHO the current package ships a lot of things which may be considered bloat since they are not at all needed for an `init`.

TL;DR
`systemd` is bloated in its nature. That may be handled by splitting packages, ... . This PR addresses a regression in nixos' `systemd` package but does not address `systemd`s bloat.

Edit: I started trying to split a `systemd-container` package from `systemd` one. The package compiles but doesn't work. The old monolithic approach is is available here: https://github.com/wucke13/nixpkgs/tree/systemd-monolithic, just in case that you change your mind regarding gnupg.

+ ~What is a nice way of inheriting all the meson flags regarding folders and destinations (`"-Drootlibdir=${placeholder "lib"}/lib"` and alike) but not all the ones regarding features (is there something like if override )? Like, how can both be split into to distinct variables of which I can then only append to one in the `systemd-container` package?~
+ When building `systemd` monolithic (all in one package), I had to add `"systemd-importd.service"` and `"dbus-org.freedesktop.import1.service"` to `upstreamSystemUnits`  (in `nixos/modules/system/boot/systemd.nix`). How can I achieve the same for something which is not part of the `systemd` package?
+ ~What does meson do if I enable a feature and disable it afterwards (using the `mesonFlags` array)? My `systemd-container` derivation ends up including everything the normal `systemd` package provides (plus more) despite me deactivating all features but `importd` and `machined`?~

Edit 2:
I have not found a way to reliably build only a a feature of systemd without the base install. It looks like most other distros (fedora) build systemd with all features and split away the results in multiple packages. Would that be a sufficient solution?

### Conclusion

+ Building only parts of `systemd` (like `systemd-importd` without all of the base `systemd-*` stuff) is beyond my capabilities.
    => The way to go is either a switch in the expression or split out paths
+ Having eventually many switches in the `systemd` compile process will create a lot permutations for all the different combinations of all the different `systemd` packages available.
+ Compiling `systemd` with all features and stripping away the different components in many outs is beyond my capabilities too

My wish is to have `machinectl` working. I fixed that. Bloated `systemd` is another issue, which has to be addressed, but not by me. I have neither the time nor the skill to come up with a decent solution for a decomposed `systemd` package (and it looks like some strategic decision should be made before somebody tries to actually implement anything).
