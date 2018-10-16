From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GTK apps run from emacs daemon do not have KDE style
Date: Tue, 16 Oct 2018 10:26:56 +0000
Message-ID: <48551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48551
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On my KDE desktop, I configured a dark theme for GTK apps. I also run emacs daemon by using the `services.emacs.enable = true;` option in `configuration.nix`, and then connects to it with `emacseditor`. However, it appears that if I run okular from emacs, using either `M-! okular`, `M-x shell <RET> okular`, or from a LaTeX mode, okular has an ugly theme. However, if I run it from a non-daemon emacs instance, it works great, so I guess that the emacs system service does not configure properly the environment variables for KDE.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.75, NixOS, 19.03pre155123.32bcd72bf28 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(leo): `""`
 - channels(root): `"nixos-19.03pre155123.32bcd72bf28"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48551
