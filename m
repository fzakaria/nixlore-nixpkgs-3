From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: krita: crashes when used with wacom stylus
Date: Tue, 22 Jan 2019 14:42:31 +0000
Message-ID: <54470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54470
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When I try to draw something in Krita with the Wacom pen of my X230T, as soon as the stylus is in range, Krita crashes with the following message: `malloc_consolidate(): invalid chunk size`

I also tried using krita from nixos-stable with `nix-shell '<stable>' -A krita --run krita`, but it crashes with the message `double free or corruption (out)` when I try to use the wacom stylus.

### Steps to reproduce

- Open Krita
- Create a new image
- Hover the wacom pen over the drawing area

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.16, NixOS, 19.03pre166987.bc41317e243 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.03pre166987.bc41317e243, stable-18.09.1974.50f41ea2fcf"`
 - channels(pbb): `"nixos-19.03pre166987.bc41317e243, stable-18.09.1974.50f41ea2fcf"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54470
