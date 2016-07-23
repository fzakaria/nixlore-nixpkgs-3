From: "svend" <svend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to disable gnome-keyring
Date: Sat, 23 Jul 2016 18:30:39 +0000
Message-ID: <7533.c234733023@nixpkgs.nixlore.dev>
In-Reply-To: <7533@nixpkgs.nixlore.dev>
References: <7533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7533#issuecomment-234733023
X-GitHub-Login: svend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be closed. Setting the keyring to false and gnome3 to true isn't a legal combination anymore:

```
services.gnome3.gnome-keyring.enable = false
services.xserver.desktopManager.gnome3.enable = true
```

```
error: The option `services.gnome3.gnome-keyring.enable' has conflicting definitions, in `/nix/store/6vi2m0k260jdpfnf3g6g8d7zxzvifgmy-nixos-16.09pre87288.ae3f767/nixos/nixpkgs/nixos/modules/services/x11/desktop-managers/gnome3.nix' and `/etc/nixos/configuration.nix'.
```
