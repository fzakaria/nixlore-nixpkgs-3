From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plasma-workspace: pinned apps to taskmanager, when launched, have an additional launcher
Date: Mon, 16 Apr 2018 05:18:59 +0000
Message-ID: <38987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38987
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I discovered this underlying behaviour whilst triaging [latte-dock](https://github.com/psifidotos/Latte-Dock/issues/993) where this is really apparent and annoying.

I'm going to make use of a screencast because it's more evident this way.

![peek 2018-04-16 00-54](https://user-images.githubusercontent.com/28888242/38790686-da82eff4-4110-11e8-913d-5c469f17aa6e.gif)


### Steps to reproduce
1. dnd an app from launcher to taskmanager or right click in launcher and select `pin to task manager`
2. :rocket:  it
3. See two launchers

Just to be very clear, this is a pinned app in the task manager. Not to the panel.
A pinned launcher to the panel would never disappear when launched.

I very suspect that this is only nixos specific because I haven't seen this anywhere else.

## Technical details
- system: `"x86_64-linux"`
- host os: `Linux 4.14.34, NixOS, 18.03.132006.6ba9b9c9fa2 (Impala)`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.0`
- channels(root): `"nixos-18.03.132006.6ba9b9c9fa2"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38987
