From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-generate-config: misplaced double quotes in boot.extraModulePackages
Date: Wed, 13 Aug 2014 11:08:38 +0000
Message-ID: <3560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3560
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to install NixOS on MacBook 5,1.  The _hardware-configuration.nix_ file generated with `nixos-generate-config` contained this line:

```
boot.extraModulePackages = [ "config.boot.kernelPackages.broadcom-sta" ];
```

`nixos-install` failed with the message

> The option value `boot.extraModulePackages' in`/etc/nixos/hardware-configuration.nix' is not a list of paths.

The error went away after i had removed the double quotes.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3560
