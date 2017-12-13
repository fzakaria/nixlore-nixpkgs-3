From: "bakhtiyarneyman" <bakhtiyarneyman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screen flicker on boot with Nvidia proprietary graphics
Date: Wed, 13 Dec 2017 09:33:36 +0000
Message-ID: <30788.c351335065@nixpkgs.nixlore.dev>
In-Reply-To: <30788@nixpkgs.nixlore.dev>
References: <30788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30788#issuecomment-351335065
X-GitHub-Login: bakhtiyarneyman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a workstation with Intel integrated graphics (Asus Z87 Sabertooth) and NVidia GPUs (so no bumblebee). I see the same flicker problem with NixOS 17.09. Everything works with Ubuntu 17.10:

```
00:02.0 VGA compatible controller: Intel Corporation Xeon E3-1200 v3/4th Gen Core Processor Integrated Graphics Controller (rev 06)
	Subsystem: ASUSTeK Computer Inc. Xeon E3-1200 v3/4th Gen Core Processor Integrated Graphics Controller
	Kernel driver in use: i915
	Kernel modules: i915
00:03.0 Audio device: Intel Corporation Xeon E3-1200 v3/4th Gen Core Processor HD Audio Controller (rev 06)
--
01:00.0 VGA compatible controller: NVIDIA Corporation GM206 [GeForce GTX 950] (rev a1)
	Subsystem: eVga.com. Corp. GM206 [GeForce GTX 950]
	Kernel driver in use: nvidia
	Kernel modules: nvidiafb, nouveau, nvidia_384_drm, nvidia_384
01:00.1 Audio device: NVIDIA Corporation Device 0fba (rev a1)
--
02:00.0 VGA compatible controller: NVIDIA Corporation GP104 [GeForce GTX 1080] (rev a1)
	Subsystem: Device 196e:119e
	Kernel driver in use: nvidia
	Kernel modules: nvidiafb, nouveau, nvidia_384_drm, nvidia_384
02:00.1 Audio device: NVIDIA Corporation GP104 High Definition Audio Controller (rev a1)
```
