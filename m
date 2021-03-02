From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/rasdaemon: init with 0.6.7
Date: Tue, 02 Mar 2021 15:11:34 +0000
Message-ID: <85039.c788979473@nixpkgs.nixlore.dev>
In-Reply-To: <85039@nixpkgs.nixlore.dev>
References: <85039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85039#issuecomment-788979473
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also got disk errors like this on an ArchLinux system. There must be a bug somewhere, either in the kernel or in Rasdaemon.  There were no corresponding smart errors and ZFS reported no data corruption on the disks. The `sector=-1` doesn't make sense to me. There is probably also no disk with `dev=0:0`.
I tried testing this PR on my server but `ras-mc-ctl --status` outputs `ras-mc-ctl: drivers not loaded.` and `/sys/devices/system/edac` does not exist. I found no kernel modules with `edac` in their name but the kernel is built with `CONFIG_EDAC_SUPPORT=y`, so it should still work, right? Rasdaemon worked fine on the same hardware with ArchLinux two months ago. Do you have an idea, why this isn't working? If not, I can try booting up ArchLinux again, maybe I can find a difference.
