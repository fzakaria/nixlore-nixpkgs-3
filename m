From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Introduce services.xserver.displayManager.defaultSession
Date: Wed, 16 Jan 2019 19:16:34 +0000
Message-ID: <54089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54089
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Thought I'd make an issue about this too, as the PR queue gets filled up pretty quickly.

Quoting from #53843 (note that `sessionPackages` was previously called `extraSessionFilePackages`):

###### Motivation for this change

Integrate `services.xserver.displayManager.sessionPackages` better with the existing session system.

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

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54089
