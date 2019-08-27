From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Decouple GNOME Shell from gnome-session
Date: Tue, 27 Aug 2019 06:51:15 +0000
Message-ID: <67546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67546
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, gnome-session depends on Shell:

https://github.com/NixOS/nixpkgs/blob/7a4a8e008988b64059e7b8f1ee5e30c0102a36e4/pkgs/desktops/gnome-3/core/gnome-session/default.nix#L49

We do not want that as it introduces unnecessary dependencies into Flashback session. Also it will make things like [`gnome-shell-with-plugins`](https://github.com/NixOS/nixpkgs/issues/59344) or [optional runtime dependencies](https://github.com/NixOS/nixpkgs/pull/67522#issuecomment-525070633) much more convenient by dropping the need to rebuild.

We would need to include the session in a similar way we already do with flashback

https://github.com/NixOS/nixpkgs/blob/7a4a8e008988b64059e7b8f1ee5e30c0102a36e4/nixos/modules/services/x11/desktop-managers/gnome3.nix#L168-L175

instead of the hardcoded package

https://github.com/NixOS/nixpkgs/blob/7a4a8e008988b64059e7b8f1ee5e30c0102a36e4/nixos/modules/services/x11/desktop-managers/gnome3.nix#L141

We also need to be mindful of env var stripping.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67546
