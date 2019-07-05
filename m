From: "demin-dmitriy" <demin-dmitriy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Git package unnecessarily depends on GCC
Date: Fri, 05 Jul 2019 17:25:57 +0000
Message-ID: <64350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64350
X-GitHub-Login: demin-dmitriy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On current master c7276b2b3d05e5191a9b5b7236d63edf49204f79 package gitMinimal depends on gcc, which blows up it's closure size.

### Steps to reproduce
```sh
$ nix-store -qR $(nix-build . -A gitMinimal --no-out-link) | grep gcc
/nix/store/dmgpvd9nl7qa0ydzlqxvdhmxgmq1d1il-gcc-7.4.0-lib
/nix/store/n4q167a25rkvb043rf0sw7z4cixgv48x-gcc-7.4.0

$ nix path-info -f . -r gitMinimal -S | sort -k2h | tail -n3
/nix/store/vyqkax7dmh1jb62klccmwkg00b9951zz-openssl-1.0.2s-dev             90747512
/nix/store/n4q167a25rkvb043rf0sw7z4cixgv48x-gcc-7.4.0                     177044600
/nix/store/835jdm4r0xwwnpi0a1683dmmj40065mm-git-2.22.0               	  345567656
```

## Technical details

On very old version of nixpkgs (6c064e6b1f34a8416f990db0cc617a7195f71588)  there was no such problem:

```sh
$ nix-store -qR $(nix-build . -A gitMinimal --no-out-link) | grep gcc
/nix/store/qc84dvliy1dzpidw10yvpi3di5f0q4vj-gcc-7.3.0-lib

$ nix path-info -f . -r gitMinimal -S | sort -k2h | tail -n3
/nix/store/ggb7k5x9855j10dz99467djx4rplg32b-perl-5.24.3               	   79216672
/nix/store/1c0dmikm575as2jqfi07zydwzfpf5jzy-perl-libwww-perl-6.15     	   80209176
/nix/store/mivirzq63vv8rwm58fl7x7nc6jfzr27w-git-2.17.0                	  152274288
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64350
