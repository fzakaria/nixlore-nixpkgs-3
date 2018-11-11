From: "jhillyerd" <jhillyerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrade to 18.03pre120540.b8f7027360 breaks Xorg under VirtualBox
Date: Sun, 11 Nov 2018 03:12:40 +0000
Message-ID: <31889.c437640114@nixpkgs.nixlore.dev>
In-Reply-To: <31889@nixpkgs.nixlore.dev>
References: <31889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31889#issuecomment-437640114
X-GitHub-Login: jhillyerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still seeing on 18.09, although video and mouse seem fine:

```
[  6418.659] (II) Module vboxvideo: vendor="Oracle Corporation"
[  6418.659]    compiled for 1.18.0, module version = 1.0.1
[  6418.659]    Module class: X.Org Video Driver
[  6418.659]    ABI class: X.Org Video Driver, version 20.0
[  6418.659] (EE) vboxvideo: module ABI major version (20) doesn't match the server's version (23)
[  6418.659] (II) UnloadModule: "vboxvideo"
[  6418.659] (II) Unloading vboxvideo
[  6418.659] (EE) Failed to load module "vboxvideo" (module requirement mismatch, 0)
[  6418.659] (II) LoadModule: "modesetting"
[  6418.660] (II) Loading /nix/store/bkjfsrkx18ydy27v95y9vnp17vkvcbn5-xorg-server-1.19.6/lib/xorg/modules/drivers/modesetting_drv.so
[  6418.660] (II) Module modesetting: vendor="X.Org Foundation"
[  6418.660]    compiled for 1.19.6, module version = 1.19.6
[  6418.660]    Module class: X.Org Video Driver
[  6418.660]    ABI class: X.Org Video Driver, version 23.0
[  6418.660] (II) LoadModule: "vboxmouse"
[  6418.660] (WW) Warning, couldn't open module vboxmouse
[  6418.660] (II) UnloadModule: "vboxmouse"
[  6418.660] (II) Unloading vboxmouse
[  6418.660] (EE) Failed to load module "vboxmouse" (module does not exist, 0)
```
