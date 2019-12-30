From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: useOSProber fails to detect (LVM-installed) OSes
Date: Mon, 30 Dec 2019 15:39:06 +0000
Message-ID: <76690.c569713146@nixpkgs.nixlore.dev>
In-Reply-To: <76690@nixpkgs.nixlore.dev>
References: <76690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76690#issuecomment-569713146
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Next possible culprit:
```
pkgdatadir=$(nix-build '<nixpkgs>' -A grub2 --no-out-link)/share/grub $(nix-build '<nixpkgs>' -A grub2 --no-out-link)/etc/grub.d/30_os-prober 
```
as root in a shell where os-prober is available.
If this does not output anything, try debugging with bash -x.
If this does output something, then the problem is that for some reason nixos-rebuild does not reinstall the bootloader.
