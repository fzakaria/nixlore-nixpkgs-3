From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Thu, 26 Jan 2017 09:00:56 +0000
Message-ID: <16654.c275338265@nixpkgs.nixlore.dev>
In-Reply-To: <16654@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654#issuecomment-275338265
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the missing directory I think it's a migration issue. I can see that we create the dir in the installer and on boot, but not on switch:

```
$ gg permissions-wrappers | grep mkdir
nixos/modules/installer/tools/nixos-install.sh:mkdir -m 0755 -p $mountPoint/var/permissions-wrappers
nixos/modules/system/boot/stage-2-init.sh:mkdir -m 0755 -p /var/permissions-wrappers
```

TBH I don't know the nixos policy on incompatible changes like that.
