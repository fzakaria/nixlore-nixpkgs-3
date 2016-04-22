From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] facetimehd: Only unload module if it is loaded
Date: Fri, 22 Apr 2016 03:14:42 +0000
Message-ID: <14883.c213226175@nixpkgs.nixlore.dev>
In-Reply-To: <14883@nixpkgs.nixlore.dev>
References: <14883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14883#issuecomment-213226175
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated with a new commit message.

```
$ sudo modprobe -v facetimehd
insmod /run/current-system/kernel-modules/lib/modules/4.4.6/kernel/drivers/media/v4l2-core/videodev.ko.xz 
insmod /run/current-system/kernel-modules/lib/modules/4.4.6/kernel/drivers/media/v4l2-core/v4l2-common.ko.xz 
insmod /run/current-system/kernel-modules/lib/modules/4.4.6/kernel/drivers/media/v4l2-core/videobuf2-core.ko.xz 
insmod /run/current-system/kernel-modules/lib/modules/4.4.6/kernel/drivers/media/v4l2-core/videobuf2-v4l2.ko.xz 
insmod /run/current-system/kernel-modules/lib/modules/4.4.6/kernel/drivers/media/v4l2-core/videobuf2-memops.ko.xz 
insmod /run/current-system/kernel-modules/lib/modules/4.4.6/kernel/drivers/media/v4l2-core/videobuf2-dma-sg.ko.xz 
insmod /run/current-system/kernel-modules/lib/modules/4.4.6/extra/facetimehd.ko.xz 

$ sudo /nix/store/36f4ryhass2vih88r6jqyk7m2lnr7zqg-module-init-tools-3.16/bin/modprobe -v -r  facetimehd; echo $?
rmmod /run/current-system/kernel-modules/lib/modules/4.4.6/extra/facetimehd.ko.xz
rmmod /run/current-system/kernel-modules/lib/modules/4.4.6/kernel/drivers/media/v4l2-core/videobuf2-dma-sg.ko.xz
rmmod /run/current-system/kernel-modules/lib/modules/4.4.6/kernel/drivers/media/v4l2-core/videobuf2-memops.ko.xz
rmmod /run/current-system/kernel-modules/lib/modules/4.4.6/kernel/drivers/media/v4l2-core/videobuf2-v4l2.ko.xz
rmmod /run/current-system/kernel-modules/lib/modules/4.4.6/kernel/drivers/media/v4l2-core/videobuf2-core.ko.xz
rmmod /run/current-system/kernel-modules/lib/modules/4.4.6/kernel/drivers/media/v4l2-core/v4l2-common.ko.xz
rmmod /run/current-system/kernel-modules/lib/modules/4.4.6/kernel/drivers/media/v4l2-core/videodev.ko.xz
0

$ sudo /nix/store/36f4ryhass2vih88r6jqyk7m2lnr7zqg-module-init-tools-3.16/bin/modprobe -v -r  facetimehd; echo $?
0
```
