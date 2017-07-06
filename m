From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adding undetected screen resolution is broken in nixos-unstable
Date: Thu, 06 Jul 2017 11:41:34 +0000
Message-ID: <27168.c313372515@nixpkgs.nixlore.dev>
In-Reply-To: <27168@nixpkgs.nixlore.dev>
References: <27168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27168#issuecomment-313372515
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you use the kernelmodesetting driver? I think that this is an upstream bug in the kernel. However, I switched to the preferred way and scale up everything and use the native resolution of my monitor.

However, I also still have the following script, maybe it helps you:
```
modeline=$(cvt -v 1920 1080 | grep Modeline | sed -e "s/Modeline //")
xrandr --newmode $modeline
modename=$(echo $modeline | awk '{ print $1; }')
xrandr --addmode eDP-1 $modename
```
But it should do the same as your old workaround :/
