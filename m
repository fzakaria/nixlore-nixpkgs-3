From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos aws: use in-kernel ixgbevf driver
Date: Wed, 14 Aug 2019 23:57:55 +0000
Message-ID: <58956.c521462248@nixpkgs.nixlore.dev>
In-Reply-To: <58956@nixpkgs.nixlore.dev>
References: <58956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58956#issuecomment-521462248
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've launched a C3 with
```
[root@ip-10-0-30-193:~]# cat /etc/nixos/configuration.nix
{ config, lib, ... }: {
  imports = [ <nixpkgs/nixos/modules/virtualisation/amazon-image.nix> ];
  ec2.hvm = true;
  boot.extraModulePackages = lib.mkForce [ config.boot.kernelPackages.ena ];
}
```
and seems like it works:
```
[root@ip-10-0-30-193:~]# ethtool -i eth0
driver: ixgbevf
version: 4.1.0-k
firmware-version:
expansion-rom-version:
bus-info: 0000:00:03.0
supports-statistics: yes
supports-test: yes
supports-eeprom-access: no
supports-register-dump: yes
supports-priv-flags: yes
```
