From: "AMDphreak" <AMDphreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE App Launcher not showing installed apps
Date: Sat, 23 Feb 2019 06:24:30 +0000
Message-ID: <56176.c466621756@nixpkgs.nixlore.dev>
In-Reply-To: <56176@nixpkgs.nixlore.dev>
References: <56176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56176#issuecomment-466621756
X-GitHub-Login: AMDphreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As mentioned in the linked issue, `kbuildsycoca5` should work.

I'll give it a go. This is poor design if this is necessary. This should not be a thing. Apps that rely on invalid caches should be self-healing (automatically recognize and fix caches).

Got errors as root:
```
[root@nixos:/home/ryan/.cache]# kbuildsycoca5
QStandardPaths: wrong ownership on runtime directory /run/user/1000, 1000 instead of 0
kbuildsycoca5 running...
kf5.kservice.sycoca: Parse error in  "/home/ryan/.config/menus/applications-merged/xdg-desktop-menu-dummy.menu" , line  1 , col  1 :  "unexpected end of file"
```
And as user:
```
[root@nixos:/home/ryan/.cache]# su ryan -c kbuildsycoca5
kbuildsycoca5 running...
kf5.kservice.sycoca: Parse error in  "/home/ryan/.config/menus/applications-merged/xdg-desktop-menu-dummy.menu" , line  1 , col  1 :  "unexpected end of file"
```
