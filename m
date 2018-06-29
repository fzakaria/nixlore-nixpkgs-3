From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GSettings override requires Gnome 3, despite usecases including most/all Gtk DEs
Date: Fri, 29 Jun 2018 13:41:22 +0000
Message-ID: <42770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42770
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Using `services.xserver.desktopManager.gnome3.extraGSettingsOverrides` requires Gnome to be installed, despite this being possibly useful for all other DEs that use Gtk. For example, this is necessary for using other WMs with MATE.


### Steps to reproduce
Give a value to that setting, and see it be ignored.


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.51, NixOS, 18.09pre143771.a8c71037e04 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos"`
 - channels(leo60228): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
(if it matters, I installed NixOS from a self-built graphical ISO off master to test; no problems were encountered other than LXQt refusing to install, which I didn't feel like experimenting with. I believe libfm-qt is too outdated for the latest Qt)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42770
