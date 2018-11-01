From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] Port switch-to-configuration script to Python
Date: Thu, 01 Nov 2018 09:55:03 +0000
Message-ID: <48378.c434990139@nixpkgs.nixlore.dev>
In-Reply-To: <48378@nixpkgs.nixlore.dev>
References: <48378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48378#issuecomment-434990139
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

grub -> zfs -> nfs-utils -> python:

```
/nix/store/kmkahiy24rg0f7vhrp784qll18jynv0n-nixos-system-nixos-19.03.git.0111c7d
╚═══activate: …rapped..WRAPPER_PATH=/nix/store/3pv2x6rz4aq751cpy1xvp2w07z2m8mmy-system-path/bin:/nix/store/3pv2…
    => /nix/store/3pv2x6rz4aq751cpy1xvp2w07z2m8mmy-system-path
    ╚═══bin/grub-bios-setup -> /nix/store/m7mkpgh50qlb4ssyg6xzd4lrnfg6px7h-grub-2.02/bin/grub-bios-setup
        => /nix/store/m7mkpgh50qlb4ssyg6xzd4lrnfg6px7h-grub-2.02
        ╚═══bin/grub-bios-setup: …jc-lvm2-2.02.177/lib:/nix/store/n9z3wxqgmvzj4vmyn7xcdpj72jfk092m-zfs-user-0.7.11-lib/lib:/nix/st…
            => /nix/store/n9z3wxqgmvzj4vmyn7xcdpj72jfk092m-zfs-user-0.7.11-lib
            ╚═══lib/libzfs.so.2.0.0: …id.anongid.-u......../nix/store/8si5yad9jb76qzk520a2kgbv8fzb5pxx-nfs-utils-2.3.3/bin/exportfs...…
                => /nix/store/8si5yad9jb76qzk520a2kgbv8fzb5pxx-nfs-utils-2.3.3
                ╚═══bin/mountstats: …#!/nix/store/bwfygfcdvis9wd1c1v51xwnwhw1hx0a0-python3-3.6.6/bin/python.# -*- …
                    => /nix/store/bwfygfcdvis9wd1c1v51xwnwhw1hx0a0-python3-3.6.6
```

People using systemd-boot will also end up with python3. Some uboot users might get away.
