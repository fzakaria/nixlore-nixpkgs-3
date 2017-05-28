From: "equalunique" <equalunique@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm crash on unstable
Date: Sun, 28 May 2017 21:13:37 +0000
Message-ID: <24172.c304540789@nixpkgs.nixlore.dev>
In-Reply-To: <24172@nixpkgs.nixlore.dev>
References: <24172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24172#issuecomment-304540789
X-GitHub-Login: equalunique
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sharing my situation here for anecdotal purposes.

Adding following line to configuration.nix has fixed a problem on my NixOS machine where gdm is used.
`systemd.targets."multi-user".conflicts = [ "getty@tty1.service" ]`

Before when running `nixos-rebuild`, I would see an error like this:
`warning: the following units failed: systemd-vconsole-setup.service`

This error no longer appears with the workaround in place. My system does not have an Nvidia GPU, rather, it's AMD A10-8700P & Radeon R6 M340DX (Lenovo ThinkPad E465). The configuration.nix and hardware.nix is attached in case anyone here is curious:
[E465_configuration.zip](https://github.com/NixOS/nixpkgs/files/1034529/E465_configuration.zip)
