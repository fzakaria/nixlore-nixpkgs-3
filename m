From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sd-image: Increase default firmware partition size
Date: Sun, 18 Aug 2019 21:24:30 +0000
Message-ID: <66850.c522356840@nixpkgs.nixlore.dev>
In-Reply-To: <66850@nixpkgs.nixlore.dev>
References: <66850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66850#issuecomment-522356840
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, OK. I was mostly wondering about the glob that gets included in the image, which went from matching...
```
❯ (cd $(nix-build -E 'with import <nixpkgs> { config.allowUnsupportedSystem = true; }; raspberrypifw')/share/raspberrypi/boot && du -sch bootcode.bin fixup*.dat start*.elf)
37K     bootcode.bin
4,5K    fixup_cd.dat
4,5K    fixup.dat
4,5K    fixup_db.dat
4,5K    fixup_x.dat
517K    start_cd.elf
3,3M    start_db.elf
2,1M    start.elf
2,7M    start_x.elf
8,6M    total
```
to
```
❯ (cd $(nix-build -E 'with import <nixpkgs> { config.allowUnsupportedSystem = true; }; raspberrypifw')/share/raspberrypi/boot && du -sch bootcode.bin fixup*.dat start*.elf)
37K     bootcode.bin
4,5K    fixup4cd.dat
4,5K    fixup4.dat
4,5K    fixup4db.dat
4,5K    fixup4x.dat
4,5K    fixup_cd.dat
4,5K    fixup.dat
4,5K    fixup_db.dat
4,5K    fixup_x.dat
569K    start4cd.elf
3,3M    start4db.elf
2,0M    start4.elf
2,6M    start4x.elf
533K    start_cd.elf
3,3M    start_db.elf
2,1M    start.elf
2,7M    start_x.elf
17M     total
```
I have little to no idea what those files mean in this context. :-)
