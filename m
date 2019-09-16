From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/boot: rename network interfaces already in stage 1
Date: Mon, 16 Sep 2019 14:44:03 +0000
Message-ID: <39329.c531809484@nixpkgs.nixlore.dev>
In-Reply-To: <39329@nixpkgs.nixlore.dev>
References: <39329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39329#issuecomment-531809484
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `nixos/modules/services/hardware/80-net-setup-link.rules` file that this copies to initrd has been deleted as of 1f03f6f; what's the correct way forward to have this behaviour in initrd now that it has apparently been obsoleted? The commit message claims that the .rules files are now obsolete and all the renaming is done in C in udev, but my initrd seems to still use `eth0` and then the device renaming fails after boot:

```
Sep 16 14:04:39 patchouli systemd-udevd[1680]: eth0: Failed to rename network interface 2 from 'eth0' to 'enp4s0': Device or resource busy
```

cc @xeji @andir (author of the commit) @erikarvstedt (author of similar PR #47664)
