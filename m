From: "frio" <frio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firmwareLinuxNonfree 2019-07-17 breaks iwlwifi
Date: Sat, 29 Feb 2020 23:01:00 +0000
Message-ID: <66575.c593003442@nixpkgs.nixlore.dev>
In-Reply-To: <66575@nixpkgs.nixlore.dev>
References: <66575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66575#issuecomment-593003442
X-GitHub-Login: frio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, it seems like one of (several, but the others are applied) kernel patches is currently missing in 5.4.22 upstream.

This can be observed by checking the revision of the card with `lspci` and observing that it's the 201NGW.  Per the various patches flying around (eg. https://www.mail-archive.com/linux-wireless@vger.kernel.org/msg59299.html), this card *should* receive the `c0` firmware (`iwlwifi-Qu-c0-hr-b0-50.ucode`), not the `b0` firmware (`iwlwifi-Qu-b0-hr-b0-50.ucode`) -- but if you check `dmesg`, it's receiving the `b0` firmware on kernels 5.4 and 5.5 under NixOS.  So, we need the applicable patch; if you naively rename the `c0` firmware to `b0`, there's a test somewhere that checks the firmware size and fails.

I've picked 5.4 as the target kernel rather than 5.5, as it's the stable kernel for 19.09.  I grabbed the patch [from Arch](https://git.archlinux.org/linux.git/patch/?id=fd1d146698d09aaac6709ae4fde90d80dbd153cd), but it's from somewhere upstream; there was just a [useful thread on their forums](https://bbs.archlinux.org/viewtopic.php?id=251430).  The other two patches seem to already be in 5.4.22, but the first patch is (seemingly) missing:

```nix
  linux_lts_iwlwifiPatched = let old = pkgs.linux_5_4; in old.override {
    # passthru = old.passthru;
    modDirVersionArg = "5.4.22";
    kernelPatches = old.kernelPatches ++ [
        {
          name = "wifi-patch-1";
          patch = ./patches/fd1d146698d09aaac6709ae4fde90d80dbd153cd.patch;
        }
      ];
    };

    linuxPackages_lts_iwlwifiPatched = pkgs.recurseIntoAttrs (pkgs.linuxPackagesFor linux_lts_iwlwifiPatched);
  };
```

The `modDirVersionArg` might not be necessary, but I had to build this on an old machine and after the two hour build, I really didn't want to fuck with it.

Once that's in, there's also *maybe* a need to grab newer firmware; there's lots of other threads floating around about firmware versions.  For the record, I seem to have everything working with the `-48` that's in `firmware-linux-nonfree`, *but* from all the other error reports out there, some people need the newer version.  The `-50` firmware seems to be missing (even upstream in https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git/).  You've got to grab it from from https://chromium.googlesource.com/chromiumos/third_party/linux-firmware/+/1202eeada8fa518772191bab3e643d13566402a5 (note the `-50` on `iwlwifi-Qu-c0-hr-b0-50.ucode`), courtesy of the notes at https://gitlab.com/emrose/xps13-7390_debian/issues/5#note_240886447.

So, for now, based on someone adding firmware to `linux-firmware-nonfree` at https://discourse.nixos.org/t/trying-to-include-custom-firmware-but-it-doesnt-appear-under-run-current-system/3044 and some other similar code at https://github.com/NixOS/nixos-hardware/blob/master/dell/xps/13-9360/default.nix, I've got:

```nix
  hardware.firmware = [
    (pkgs.runCommandNoCC "add-new-Qu-firmware" {} ''
      mkdir -p $out/lib/firmware
      cp ${./iwlwifi-Qu-c0-hr-b0-50.ucode} $out/lib/firmware/iwlwifi-Qu-c0-hr-b0-50.ucode
    '')
  ];
```

... and my wifi is working.  Hope this helps whoever stumbles on this issue next.  I'll raise some other tickets/PRs/etc. to try and get this into the nixos-hardware repo, and I'll check on what's happening in the kernel mailing lists as to why this patch is missing from the later 5.4.x kernels.  I'm also unsure why the requisite firmware isn't in the mainline nonfree repo, but I'll leave that to greater minds.
