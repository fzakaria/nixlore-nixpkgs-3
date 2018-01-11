From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: at-spi2-core: failed to connect to socket
Date: Thu, 11 Jan 2018 13:38:14 +0000
Message-ID: <33744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33744
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It seems that all gtk applications cannot connect to accessibility bus on unstable NixOS.

For instance, running `gedit` on a terminal I am getting:
```
$ gedit

** (gedit:11959): WARNING **: Couldn't connect to accessibility bus: Failed to connect to socket /tmp/dbus-cbjLtIjt2o: Connection refused
```

The service is enabled in `configuration.nix`:
``` nix
  services.gnome3.at-spi2-core.enable = true;
```

It seems that the window manager or desktop is irrelevant, as it happens with openbox, fluxbox, enlightenment, mate, and others.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.12, NixOS, 18.03pre125026.f607771d0f5 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-18.03pre125026.f607771d0f5"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33744
