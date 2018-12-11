From: "Jomik" <Jomik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Plasma 5] Reverse/natural scrolling doesn't stick
Date: Tue, 11 Dec 2018 15:44:08 +0000
Message-ID: <51875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51875
X-GitHub-Login: Jomik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Reverse scrolling in Plasma 5 gets disabled. Sometimes.
Also doesn't seem to abide by `services.xserver.libinput.naturalScrolling = true;`

### Steps to reproduce
Tick `Reverse Scrolling` - `Vertical` in touchpad settings in Plasma 5
`nixos-rebuild switch`
`reboot`
Observe that reverse scrolling is not active. When settings are opened, a warning will pop up that the shown settings are not the ones active.

## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.87, NixOS, 18.09.1636.b144dfa3b27 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1636.b144dfa3b27"`
 - channels(jomik): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

[Gist of my configuration.nix](https://gist.github.com/Jomik/df7f6a8f340a4c5347cfb8c9ff584863)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51875
