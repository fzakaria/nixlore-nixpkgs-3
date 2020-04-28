From: "M-Gregoire" <M-Gregoire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Grub: Can't set Gfx mode
Date: Tue, 28 Apr 2020 13:27:25 +0000
Message-ID: <86207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86207
X-GitHub-Login: M-Gregoire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry, I'm unsure whether this is a nixpkgs, NixOS or grub issue. I'm trying to change the resolution of my Grub menu.

To do so, I've went to Grub command line, and used `videoinfo`. I got the following output:
```
List of supported video modes:
Legend: mask/position=red/green/blue/reserved
Adapter `EFI GOP driver':
  0x000   720  x  400  x 32 (2880) Direct color, mask: 8/8/8/8  pos:  16/8/0/24
  0x001   640  x  400  x 32 (2560) Direct color, mask: 8/8/8/8  pos:  16/8/0/24
  0x002   800  x  600  x 32 (3200) Direct color, mask: 8/8/8/8  pos:  16/8/0/24
* 0x003   1024 x  768  x 32 (4096) Direct color, mask: 8/8/8/8  pos:  16/8/0/24
  0x004   1280 x  1024 x 32 (5120) Direct color, mask: 8/8/8/8  pos:  16/8/0/24
  0x005   1920 x  1440 x 32 (7680) Direct color, mask: 8/8/8/8  pos:  16/8/0/24
EDID version: 1.3
  Preferred mode: 2560x1440
```
(As far as I understand, the "Preferred mode:" is not actually supported since it doesn't appear in the list)

So according to the documentation, I did:
```
boot.loader.grub.gfxmodeEfi = "1920x1440,1280x1024,1024x768,auto";
boot.loader.grub.gfxpayloadEfi = "keep";
# I'm in EFI mode but just to be sure this is not the issue
boot.loader.grub.gfxmodeBios = "1920x1440,1280x1024,1024x768,auto";
boot.loader.grub.gfxpayloadBios = "keep";
```
*Note*: I also tried specifying the depth (x32) for each resolution

I can check my modification is applied, `cat /boot/grub/grub.cfg`:
```
...
            insmod font
            if loadfont ($drive1)//converted-font.pf2; then
              insmod gfxterm
              if [ "${grub_platform}" = "efi" ]; then
                set gfxmode=1920x1440,1280x1024,1024x768,auto
                set gfxpayload=keep
              else
                set gfxmode=1920x1440,1280x1024,1024x768,auto
                set gfxpayload=keep
              fi
              terminal_output gfxterm
            fi
...
```

But, I still stay at the original 1024x768.

So I wondered whether it is possible that Grub doesn't enter in the `if` so the `set gfxmode` is never executed.
To be sure, I added:
```
  boot.loader.grub = {
    extraConfig = ''
      set gfxmode=1920x1440,1280x1024,1024x768,auto
      set gfxpayload=keep
    '';
  };
```

But grub is still in 1024x768.

I'm not very knowledgeable with Grub: Could a module be missing? Am I doing something wrong? Is this a bug?

Thank you for any help you can provide

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86207
