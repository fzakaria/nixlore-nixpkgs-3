From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kodi + raspberrypi3 + hw acceleration
Date: Sun, 03 May 2020 04:54:18 +0000
Message-ID: <53124.c623053986@nixpkgs.nixlore.dev>
In-Reply-To: <53124@nixpkgs.nixlore.dev>
References: <53124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53124#issuecomment-623053986
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey! Thanks for sharing what you discovered. I've been looking at this myself, for a Pi 4, and I was hoping to get hardware acceleration of encoding/decoding in `ffmpeg` by enabling MMAL and OMX. Turns out what I tried was similar to the above, in order to link with the corresponding userland `.so`, only to discover - like you - that all those userland libs are 32-bit only. That seems to be the case even with the [latest versions](https://github.com/raspberrypi/firmware/tree/master/opt/vc/lib), so I'm guessing that the only acceleration that will be available under NixOS `aarch64` will be via V4L2. I've got the `vc4-fkms-v3d.dtbo` device overlay enabled but it doesn't seem to offer any superpowers to `ffmpeg-full` afaict.

It's all a bit confusing and disappointing, really: the people claiming full support for accelerated h264, h265 and HEVC encoding/decoding appear to be running 32-bit kernels with the 32-bit userland libs, plus versions of `ffmpeg` / `vlc` / `kodi` etc. compiled with support for apparently-outdated acceleration methods and linked to those userland libs. Trying really hard to avoid resorting to Raspbian. :-)

> Only need to bump kernel and give it a try.

What would be the process for this? There's a 5.x kernel now, and the stuff in the firmware repo is a mix of 5.x and 4.x stuff from what I can see. I expect they have to match up to some extent.
