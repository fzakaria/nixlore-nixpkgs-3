From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvidia: Bump beta driver to 361.18
Date: Mon, 01 Feb 2016 23:46:08 +0000
Message-ID: <12719.c178261602@nixpkgs.nixlore.dev>
In-Reply-To: <12719@nixpkgs.nixlore.dev>
References: <12719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12719#issuecomment-178261602
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested it. Unfortunately it doesn't work, and I don't think it has to do with the stable/beta difference. nvidia changed something in between versions; now none of my applications can use it, and there's no error messages that I can see. It's all in perfect shape. It just doesn't do anything.

Well, there are a _few_ errors:
```
➜  nvidia git:(nvidia) ✗ glxinfo                                                                                                                ~/dev/nvidia
name of display: :0
Error: couldn't find RGB GLX visual or fbconfig
Error: couldn't find RGB GLX visual or fbconfig
```
I think this one's a bit beyond me.
```
➜  nvidia git:(nvidia) ✗ sudo journalctl -k | grep -i nvidia                                                                                    ~/dev/nvidia
Feb 01 23:12:07 saya kernel: nvidia-nvlink: Nvlink Core is being initialized, major device number 250
Feb 01 23:12:07 saya kernel: [drm] Initialized nvidia-drm 0.0.0 20150116 for 0000:01:00.0 on minor 0
Feb 01 23:12:07 saya kernel: NVRM: loading NVIDIA UNIX x86_64 Kernel Module  361.18  Sat Jan  9 21:27:18 PST 2016
Feb 01 23:12:07 saya kernel: nvidia-uvm: Loaded the UVM driver in lite mode, major device number 249
Feb 01 23:12:09 saya kernel: nvidia-modeset: Loading NVIDIA Kernel Mode Setting Driver for UNIX platforms  361.18  Sat Jan  9 20:45:38 PST 2016
Feb 01 23:12:09 saya kernel: nvidia-modeset: Allocated GPU:0 (GPU-385b65ca-980e-5687-c0de-8d863abf26a7) @ PCI:0000:01:00.0
```
```
➜  nvidia git:(nvidia) ✗ sprunge < /var/log/X.0.log                                                                                             ~/dev/nvidia
http://sprunge.us/JXDS
```
