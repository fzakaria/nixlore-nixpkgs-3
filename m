From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Live USB/DVD fails in UEFI mode
Date: Fri, 11 Nov 2016 23:16:23 +0000
Message-ID: <7132.c260077743@nixpkgs.nixlore.dev>
In-Reply-To: <7132@nixpkgs.nixlore.dev>
References: <7132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7132#issuecomment-260077743
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding @matthiasbeyer's [comment](https://github.com/NixOS/nixpkgs/issues/7132#issuecomment-115802320) on the error message
```
mount: mounting /dev/root on /mnt-root/iso failed: No such file or directory
```
I believe this is actually offtopic, but this issue comes up in a Google search, so I want to repeat the solution here.

I get that error when trying to boot from a USB drive where the label isn't `NIXOS_ISO`. You can set that using `mlabel` (which from the `mtools` package).
``` bash
sudo mlabel -i <device> -s ::"NIXOS_ISO  "
```
Note the spaces that pad the label name to exactly 11 characters.
