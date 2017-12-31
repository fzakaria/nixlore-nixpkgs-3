From: "jaens" <jaens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GDK_PIXBUF_MODULE_FILE should not be set in DE modules (KDE, Xfce)
Date: Sun, 31 Dec 2017 04:12:54 +0000
Message-ID: <33231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33231
X-GitHub-Login: jaens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Having both enabled at once in NixOS results in the following error:
`
error: The unique option 'environment.variables.GDK_PIXBUF_MODULE_FILE' is defined multiple times, in '/home/jaen/Repositories/nixpkgs/nixos/modules/services/x11/desktop-managers/plasma5.nix' and '/home/jaen/Repositories/nixpkgs/nixos/modules/services/x11/desktop-managers/xfce.nix'.
`

(on the `nixos-unstable` channel)


### Steps to reproduce

```
  services.xserver.desktopManager.plasma5.enable = true;
  services.xserver.desktopManager.xfce.enable = true;
```

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.5, NixOS, 18.03.git.8989149 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-18.03pre122666.afe9649210c"`
 - channels(jaen): `""`
 - nixpkgs: `/home/jaen/Repositories/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33231
