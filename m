From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xf86-video-intel: release is very old and possibly incompatible with current kernel; consider building from git?
Date: Wed, 18 Jan 2017 12:46:16 +0000
Message-ID: <21953.c273466385@nixpkgs.nixlore.dev>
In-Reply-To: <21953@nixpkgs.nixlore.dev>
References: <21953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21953#issuecomment-273466385
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Oh, indeed -- for some reason I assumed that `services.xserver.videoDrivers` also covers Mesa drivers that are installed, but we just install them all so that's not an issue.

Then yes, as @Mic92 said it's a matter of documentation and `nixos-generate-config`. I also agree that we can use Arch's git revisions. [Ubuntu](https://launchpad.net/ubuntu/+source/xserver-xorg-video-intel), [Debian](https://packages.debian.org/sid/xserver-xorg-video-intel) and [Fedora](https://apps.fedoraproject.org/packages/xorg-x11-drv-intel) also use some Git revisions.

EDIT: Regarding Intel drivers usage -- I think it's still useful to have them around, if only to support older GPUs (I'm not sure if GLAMOR works okay with them, IIRC Intel used to have terrible 3D acceleration capabilities). Otherwise we can follow others' example and assume that they know better what Intel expects.
