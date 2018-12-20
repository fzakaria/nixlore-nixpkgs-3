From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: quassel-daemon unnecessary dependencies
Date: Thu, 20 Dec 2018 18:31:20 +0000
Message-ID: <52583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52583
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

quassel-daemon depends on qt5-base, which pulls in wayland, libX11, gtk and all sorts of stuff that I definitely don't want to have on my headless server. 

### Steps to reproduce

Enable the quassel service
`services.quassel.enable = true;`

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.79, NixOS, 18.09.1763.fbb7dbdb95d (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1763.fbb7dbdb95d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52583
