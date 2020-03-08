From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: generated xsession script shouldn't simply start window manager and then start desktop manager
Date: Sun, 08 Mar 2020 20:20:23 +0000
Message-ID: <82074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82074
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Right now the generated [xsession](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/display-managers/default.nix#L393-L396) script simply starts the window manager then starts the desktop manager, this is not ideal for the following reasons:
1. If spawned separately, the processes spawned by the window manager will not enjoy the environment variables set by the DM, which is needed for app themes, etc.
2. It is fundamentally the DM's responsibility to swap out its own window manager for an external window manager and every DM does it differently, for example KDE takes an environment variable `KDEWM` where gnome takes a command-line argument. So I think the function that generates xsession script (`xsession`, in this case) should be defined in the DM's module instead of a top-level module (you could, but you'll need to distinguish DMs so that's essentially the same (something something expressions problem)).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82074
