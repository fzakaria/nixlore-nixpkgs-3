From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Increase the system user id range
Date: Wed, 31 Jul 2019 22:15:59 +0000
Message-ID: <65698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65698
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**This is now a full RFC at NixOS/rfcs#52**

This enlarges the system uid/gid range 6-fold, from 100 to 600 ids. This
is a preventative measure against running out of dynamically allocated
ids for NixOS services with `isSystemUser`, which should become the
preferred way of allocating uids for non-real users if `DynamicUser` isn't applicable.

#### Motivation for this change
We're running out of static uid/gid's in the standard range from 0 to 400, only ~85 are left: https://github.com/NixOS/nixpkgs/blob/9fe0552e4db1253e0a714ed50e288cde217ddab1/nixos/modules/misc/ids.nix#L341-L344

While it might be possible to assign another range for static id's, that's just an ugly solution, and having to declare static id's has always been a bit of a pain.

A better solution is to not assign static id's for services, but to use NixOS dynamic user allocation (happening by default, when `uid/gid = null`). Specifically with `isSystemUser = true` such that ids get allocated in the range `SYS_{U,G}ID_MIN` (400) - `SYS_{U,G}ID_MAX` (499 before this change, 999 after), meaning the range above 1000 can be used exclusively by real users.

Why extend it to 999? Because a limit of 100 ids means that over the lifetime of a NixOS system, users can only ever run 100 different services, since id's aren't repurposed after a service is disabled (See a57bcd38b49bfe9d048b12de3c839bc72b298d2e), which is a bit on the low side. And 999 (=`{U,G}ID_MIN-1`) is also the default value anyways, see `man login.defs`.

This means that instead of having a limit of 400 static uids for *all* NixOS services in nixpkgs, we have a limit of 600 dynamic uids for all NixOS services *ever enable* on a single system.

##### But isn't it bad to not use static id's for services?

I don't think so. One reason I can think of for having static id's is for some service that needs to transfer its files across NixOS machines, but this is not the case for most services. Another reason might be that loading data from backups into a new NixOS installation will make services not work due the mismatch of data and service ids. This is however not a problem if `/var/lib/{u,g}id-map` gets restored as well, and also not a problem if services use `StateDirectory` or `systemd.tmpfiles` which fixes permissions on service start.

See https://github.com/NixOS/nixpkgs/issues/60732#issuecomment-510027542 for a previous discussion

cc @ryantm @arianvp @aanderse @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/pull/65698
base-commit: dd6261cabec24796c943bfa623c1dd1110aab4f9
