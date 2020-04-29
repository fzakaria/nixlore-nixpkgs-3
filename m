From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skypeforlinux: 8.58.0.93 -> 8.59.0.77
Date: Wed, 29 Apr 2020 01:34:24 +0000
Message-ID: <86256.c620941553@nixpkgs.nixlore.dev>
In-Reply-To: <86256@nixpkgs.nixlore.dev>
References: <86256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86256#issuecomment-620941553
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Binary compiles and runs fine:

```bash
$ gh pr checkout bachp:skypeforlinux-8.59.0.77
# ..
Switched to branch 'skypeforlinux-8.59.0.77'
$ nix-shell -I nixpkgs=. -p skypeforlinux
these derivations will be built:
  /nix/store/271mhjwb997wxvyk3mc6lln1g3zyng4w-skypeforlinux-8.59.0.77.drv
these paths will be fetched (9.60 MiB download, 47.14 MiB unpacked):
# ..
$ which skypeforlinux 
/nix/store/wklixy1636hby73ah2s6f0k8i6n4w2lc-skypeforlinux-8.59.0.77/bin/skypeforlinux

$ skypeforlinux 
Fontconfig warning: "/etc/fonts/fonts.conf", line 86: unknown element "blank"
(electron) 'setZoomLevel function' is deprecated and will be removed. Please use 'zoomLevel property' instead.
(electron) 'getZoomLevel function' is deprecated and will be removed. Please use 'zoomLevel property' instead.
(electron) 'setBadgeCount function' is deprecated and will be removed. Please use 'badgeCount property' instead.
ioctl failed for wlan0, errno = 19 (No such device)
ioctl failed for wlp2s0, errno = 19 (No such device)
ioctl failed for wlp3s0, errno = 19 (No such device)
```

 -  Camera feed in settings works fine.
 -  Made a successful test call.
