From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] nixos/displayManager: introduce defaultSession
Date: Sat, 12 Jan 2019 13:40:41 +0000
Message-ID: <53843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53843
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Integrate `services.xserver.displayManager.sessionPackages` better with the existing session system.

resolves https://github.com/NixOS/nixpkgs/issues/54089

###### services.xserver.displayManager.defaultSession

There's two ways of providing graphical sessions now:
1. `displayManager.session` via. `desktopManager.session` and
  `windowManager.session`
2. `displayManager.sessionPackages`

`sessionPackages` doesn't make a distinction between desktop and window
managers. This makes selecting a session provided by a package using
`desktopManager.default` nonsensical.

We therefor introduce `displayManager.defaultSession` which can select a session
from either `displayManager.session` or `displayManager.sessionPackages`.

It will default to `desktopManager.default + windowManager.default` as before.
If the dm default is "none" it will select the first provided session from
`sessionPackages`.

###### services.xserver.displayManager.sessionPackages

Note `extraSessionFilePackages` is renamed to the less verbose `sessionPackages`.

When adding a package, `foo`, to `sessionPackages` session names are now required to be specified in `foo.passthru.providedSessions`, this is used to validate `defaultSession` at evaluation time.

At build time `mkDesktops` will check that the sessions provided by a package is actually present, bailing out if not, hopefully preventing typos etc.

closes #39871 

###### Things done

Ran these tests succesfully:
- [x] gnome3
- [x] sddm
- [x] plasma5
- [x] lightdm
- [x] xfce



------------------------

After `default` options deprecation:

- [x] gdm+xfce+openbox
- [x] lightdm+xfce+openbox
- [x] lightdm+gnome-flashback-metacity

---
GitHub: https://github.com/NixOS/nixpkgs/pull/53843
base-commit: 367676ce82b3b5e63f322b335ed8a2bc3b4216bc
