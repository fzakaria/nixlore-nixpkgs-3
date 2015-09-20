From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broadcom drivers don't compile with linuxPackages_4_2
Date: Sun, 20 Sep 2015 19:51:19 +0000
Message-ID: <9948.c141827172@nixpkgs.nixlore.dev>
In-Reply-To: <9948@nixpkgs.nixlore.dev>
References: <9948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9948#issuecomment-141827172
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aaronlevin:

Ok, so this suggests that there's a firmware that has to be fetched separately for `brcmfmac`: http://askubuntu.com/questions/639198/macbook-11-5-wifi-14e443ba-doesnt-work-on-14-04

In fact, I just realized that's what the link form earlier was suggesting, that on Gentoo one would need to install their `sys-kernel/linux-firmw` package to get the firmware.

After a little detective work, it looks like we have the relevant firmware (`brcmfmac43602-pcie.bin`) available as part of our `firmwareLinuxNonfree` package. You should be able to add the following to your config to make the extra firmware available:

```
hardware.enableAllFirmware = true;
```

After that, you'll want to remove any references to `wl` in your config, and I think replace them with `brcmfmac`. After a restart, you might want to try greping `lsmod` for `brcmfmac` and/or grep `lspci -v` (which will tell you which kernel module is in use for each device). After all of that, hopefully wifi works :).

Unfortunately, my device isn't supported, otherwise I'd be my own guinea pig. Mind giving that a go?
