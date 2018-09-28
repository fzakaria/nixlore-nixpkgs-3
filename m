From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Restarts of accountservice crashes gnome3
Date: Fri, 28 Sep 2018 12:14:00 +0000
Message-ID: <47475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47475
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
If account-daemon restarts in a gnome3 session it totally breaks and becomes unusable.

What happens for me if account-daemon restarts is that I see the screen flash like the login animation from gdm. All programs are still up. But the mouse is frozen and I can't even switch to a tty with my keyboard. The only thing that it actually responds to seems to be Ctrl+Alt+Delete which triggers a reboot. And this indicates that I'm actually in a tty but I see an image of my gnome-session.

This is a problem when doing nixos-rebuild switch etc.

I had a proposed fix in https://github.com/NixOS/nixpkgs/pull/45936 but dropped my branch because I was unsure if that fixed the issue, but I'm having that overriden in my personal config here: https://github.com/etu/nixconfig/commit/052b9d67adc4581532e7805b78c2da1fd492c3ff

And it's much better while doing `nixos-rebuild switch` or `nixos-rebuild test` or so than it was before.

### Steps to reproduce
This can be tested by just doing a `sudo systemctl restart accounts-daemon.service`.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.72, NixOS, 19.03pre153701.46651b82b87 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.2`
 - channels(etu): `""`
 - channels(root): `"nixos-19.03pre153701.46651b82b87"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

cc @talyz @jtojnar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47475
