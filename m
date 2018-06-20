From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gnome3 on Wayland sets `SSH_AUTH_SOCK` which breaks stuff
Date: Wed, 20 Jun 2018 05:50:17 +0000
Message-ID: <42291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42291
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Gnome3 on Wayland sets `SSH_AUTH_SOCK` to `/run/user/1000/keyring/ssh` for no good reason:

https://unix.stackexchange.com/questions/315004/where-does-gnome-keyring-set-ssh-auth-sock
https://github.com/GNOME/gnome-session/commit/a8896ccad65583885735a04205351f48a42f29ae

Couple of places in Nixos relies on `SSH_AUTH_SOCK` being initially empty:

https://github.com/NixOS/nixpkgs/search?q=SSH_AUTH_SOCK&unscoped_q=SSH_AUTH_SOCK


### Steps to reproduce

Use Gnome3 on Wayland.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.48, NixOS, 18.09pre142796.4b649a99d84 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos"`
 - channels(dpc): `"nixpkgs-18.09pre137243.31effc1d7d5"`
 - nixpkgs: `/home/dpc/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42291
