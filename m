From: "aaronlevin" <aaronlevin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broadcom drivers don't compile with linuxPackages_4_2
Date: Sun, 20 Sep 2015 19:14:02 +0000
Message-ID: <9948.c141821937@nixpkgs.nixlore.dev>
In-Reply-To: <9948@nixpkgs.nixlore.dev>
References: <9948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9948#issuecomment-141821937
X-GitHub-Login: aaronlevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cstrahan yes, I have exactly that on the `lsmod`:

```
[aaronlevin@aaronlevin-nixos:~]$ lsmod | grep wl
wl                   6294258  0
cfg80211              440586  1 wl
```

I think `wl` is attempted to get loaded but there's an error? Here is what dmesg says:

```
$ dmesg | grep wl
[    0.481423] wl: module license 'MIXED/Proprietary' taints kernel.
[    0.521045] wl driver 6.30.223.248 (r487574) failed with code 1
[    0.521047] [wl_cfg80211_detach()] in ndev=ffff88046abb1000: IEEE80211ptr=          (null)
```

I'll match your config and see what happens.
