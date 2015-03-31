From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos: iso-image: use syslinux bootloader for USB booting support
Date: Tue, 31 Mar 2015 12:27:33 +0000
Message-ID: <4678.c88065815@nixpkgs.nixlore.dev>
In-Reply-To: <4678@nixpkgs.nixlore.dev>
References: <4678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4678#issuecomment-88065815
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so now I created clean clone, then removed the .git directory as it seems to affect the derivation names (!), and checked for nonexistence of ./result. I used the same commit v/iso-full e19ac248ae5 to have the determinism changes.

```
$ nix-build nixos/release.nix -A iso_minimal.x86_64-linux
/nix/store/4dmnrgy3fpvwicxrv60x6plzvdvk6asv-nixos-iso-15.05pre56789.gfedcba
```

which links to

```
$ sha256sum /nix/store/0agy1vszv3ifdrzvff8gdmfn557n2dg9-iso9660-image/iso/nixos-minimal-15.05pre56789.gfedcba-x86_64-linux.iso
2a3dee41aac9403cc46b4102468032d20d3a90355eee90214a2ee045747849b4  /nix/store/0agy1vszv3ifdrzvff8gdmfn557n2dg9-iso9660-image/iso/nixos-minimal-15.05pre56789.gfedcba-x86_64-linux.iso
```

@bobvanderlinden (or others): can you reproduce this? (if you remove .git... I tested that touching files shouldn't affect the derivation names at least, and probably not even the contents)
