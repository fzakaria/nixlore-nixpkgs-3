From: "ygaeon" <ygaeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Grub: Can't set Gfx mode
Date: Mon, 09 Dec 2024 09:54:31 +0000
Message-ID: <86207.c2527445679@nixpkgs.nixlore.dev>
In-Reply-To: <86207@nixpkgs.nixlore.dev>
References: <86207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86207#issuecomment-2527445679
X-GitHub-Login: ygaeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm experiencing this exact thing now. 
Can see my configurations being added to `/boot/grub/grub.cfg` but when booting `/boot/EFI/NixOS-boot/grubx64.efi` the configuration is seemingly not used.
I'm on a HiDPI laptop and that makes the boot menu quite unreadable in 4k.

`/etc/nixos/configuration.nix`
```
...
boot.loader.grub = {
  gfxmodeBios = "960x540";
  gfxpayloadBios = "text";
  gfxmodeEfi = "960x540";
  gfxpayloadEfi = "text";
};
...
```

`/boot/grub/grub.cfg`
```
...
        insmod font
        if loadfont ($drive1)//converted-font.pf2; then
          insmod gfxterm
          if [ "${grub_platform}" = "efi" ]; then
            set gfxmode=960x540
            set gfxpayload=text
          else
            set gfxmode=960x540
            set gfxpayload=text
          fi
          terminal_output gfxterm
        fi
...
```

**Update:**
I rebooted and ran the `videoinfo` from grub CLI and discovered that the `xrandr` reported resolution of `960x540` wasn't listed. After changing to one of the listed resolutions (eg. `1024x768`) I got it to work.
