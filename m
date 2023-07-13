From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't continue boot with missing LUKS disk
Date: Thu, 13 Jul 2023 20:04:52 +0000
Message-ID: <74281.c1634833774@nixpkgs.nixlore.dev>
In-Reply-To: <74281@nixpkgs.nixlore.dev>
References: <74281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74281#issuecomment-1634833774
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, with `boot.initrd.systemd.enable = true;`, you actually can make the failure acceptable with `boot.initrd.luks.devices.<name>.crypttabExtraOpts = ["nofail"];` because systemd initrd uses `systemd-cryptsetup-generator`.

Similarly, it's actually kind of a mistake that NixOS's LUKS options always cause devices to be unlocked in initrd. There's no easy way to do this right, since there's no easy way to tell which devices are required for which file systems. But the point is that the sysadmin *should* be putting their LUKS devices into `environment.etc."crypttab"` when it's possible to decrypt them in stage 2 instead of initrd. That way `systemd-cryptsetup-generator` can cause the devices to be unlocked during boot with proper systemd unit ordering/dependencies.
