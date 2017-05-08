From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iso-image: add option for copytoram
Date: Mon, 08 May 2017 10:36:57 +0000
Message-ID: <25611.c299832703@nixpkgs.nixlore.dev>
In-Reply-To: <25611@nixpkgs.nixlore.dev>
References: <25611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25611#issuecomment-299832703
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works nicely on legacy bios:

```
qemu-system-x86_64 -m 4G --enable-kvm -cdrom $(nix-build -A iso_minimal.x86_64-linux.out nixos/release.nix)/iso/*.iso
```

And on EFI:

```
qemu-system-x86_64 -m 4G --enable-kvm -bios $(nix-build -A pkgs.OVMF)/FV/OVMF.fd -cdrom $(nix-build -A iso_minimal.x86_64-linux.out nixos/release.nix)/iso/*.iso
```

Code looks fine to me too :+1:
