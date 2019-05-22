From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard service: allow empty interfaces
Date: Wed, 22 May 2019 09:13:20 +0000
Message-ID: <61743.c494721573@nixpkgs.nixlore.dev>
In-Reply-To: <61743@nixpkgs.nixlore.dev>
References: <61743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61743#issuecomment-494721573
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is also useful when using systemd-networkd to setup wireguard interfaces.

Currently, one has to manually set

`boot.extraModulePackages = [ kernel.wireguard ];`, and optionally `environment.systemPackages = [ pkgs.wireguard-tools ];`

To load the kernel module - having `networking.wireguard.enable` available for that is quite convenient.

cc @Mic92
