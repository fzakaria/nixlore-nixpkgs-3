From: "roastiek" <roastiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm crash on unstable
Date: Sun, 07 May 2017 09:12:24 +0000
Message-ID: <24172.c299692233@nixpkgs.nixlore.dev>
In-Reply-To: <24172@nixpkgs.nixlore.dev>
References: <24172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24172#issuecomment-299692233
X-GitHub-Login: roastiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have managed to get GDM running on my desktop with a nvidia card. There are two separated problems.

First, GDM starts on vt1 (tty1), so the conflict with `getty@tty1.service` is really needed. It is event present in the official systemd unit shipped with GDM.

Second, GDM runs the Xserver as non root user. However nvidia driver needs to be able create devices in the `/dev/` folder.
The solution is to create those devices before the Xserver is started. I'm using these udev rules
```
services.udev.extraRules =  ''
  KERNEL=="card*", SUBSYSTEM=="drm", DRIVERS=="nvidia", RUN+="${pkgs.coreutils}/bin/mknod -m 0666 /dev/nvidia%n c 195 %n"
  KERNEL=="nvidia", RUN+="${pkgs.coreutils}/bin/mknod -m 0666 /dev/nvidiactl c 195 255"
  KERNEL=="nvidia_modeset", RUN+="${pkgs.coreutils}/bin/mknod -m 0666 /dev/nvidia-modeset c 195 254"
'';
```

Nvidia solves this with `nvidia-modprobe` utility which is setuid binary that can make nvidia devices and is called from nvidia xorg driver. But is hardcoded as `/usr/bin/nvidia-modpobe` in all the nvidia blobs. However even nvidia docs recommends udev before `nvidia-modprobe`

PS:
- gdm on wayland with nvidia does not work in 3.22, but it looks like newer version could supported it.
- i needed to turn off journald rate limiting to see all gdm logs and be able to debug this problem.
