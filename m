From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE4 libraries duplication/inconsistency
Date: Wed, 18 Mar 2015 19:44:24 +0000
Message-ID: <6883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6883
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The recent "KDE Applications" (`pkgs.kdeApps_stable`) releases come with a release of KDE4 kdelibs. This kdelibs identifies itself as version 4.14.6, as can be seen in applications within this package set that end up linked to it (About dialog, ldd). However, we also have kdelibs and other kde4 libraries in the original KDE4 packages (`pkgs.kde4`). The latest kdelibs version there is 4.14.3.

This by itself is not too bad, but the problem is that the `kdeApps` expressions make use of certain packages from `pkgs.kde4` as dependencies. This is not good, because an application may then depend on both variants of kdelibs. Which one ends up being loaded at runtime may be a matter of chance more than anything else.

This can be checked using `ldd`. In my case, for example, Akregator (in `pkgs.kdeApps_stable.kdepim`) is linked to the new kdelibs, while Okular (`pkgs.kdeApps_stable.okular`) is linked to the old kdelibs.

```
$ ldd $(nix-build -A pkgs.kdeApps_stable.kdepim --no-out-link)/bin/akregator |grep kdecore
        libkdecore.so.5 => /nix/store/safajj2kzs57bx6y4mc025882wm0sf88-kdelibs-4.14.6/lib/libkdecore.so.5 (0x00007f39d75a7000)
$ ldd $(nix-build -A pkgs.kdeApps_stable.okular --no-out-link)/bin/okular |grep kdecore
        libkdecore.so.5 => /nix/store/2rhs2i291j6bz4vrdpppvvhqr8v86laa-kdelibs-4.14.3/lib/libkdecore.so.5 (0x00007f3cd3acf000)
```

Any suggestions we could clean this up? I see two ways:
1. Get rid of dependencies on `kde4` within the kdeApps expression. Instead, somehow build the KDE4 dependencies that are not part of kdeApps within the kdeApps expression, so they are built agains the kdeApps kdelibs.
2. Do not build kdelibs as part of the kdeApps expression, but rely on the expressions in kde4. Preferably we modify those so that the updated kdelibs are used, and the older 4.14.3 would be gone.

I have made a proof of concept of the first approach: https://github.com/ambrop72/nixpkgs/commit/8d057da664a0dd87cc4955c83a84dee96069bd75

I have noticed that the of the `kdeApps` KDE4 applications, the ones that are linked to the new 4.14.6 kdelibs will have some problems with the application styles (the KDE5 style settings have no effect on them). But this seems like some simple integration that is done in kde4 kdelibs but not in kdeApps kdelibs.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6883
