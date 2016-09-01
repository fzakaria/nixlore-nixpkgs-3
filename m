From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Grub should check if kernel/initrd/init exist while generating the grub.cfg
Date: Thu, 01 Sep 2016 08:18:17 +0000
Message-ID: <17531.c244009064@nixpkgs.nixlore.dev>
In-Reply-To: <17531@nixpkgs.nixlore.dev>
References: <17531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17531#issuecomment-244009064
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's how the logic should go, but it requires a substantial refactoring:
- determine if `/nix/store` and `/boot/` are the same filesystem
- if yes, use symlinks, otherwise copy the kernels
- figure out what the device for boot mountpoint is
- check if boot device + path really exist
- generate the grub menu
