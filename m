From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ALSA permission errors after update
Date: Fri, 19 Aug 2016 08:18:58 +0000
Message-ID: <5408.c240957367@nixpkgs.nixlore.dev>
In-Reply-To: <5408@nixpkgs.nixlore.dev>
References: <5408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5408#issuecomment-240957367
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Encountered same problem, reboot doesn't fix it for me.

strace shows:

```
open("/dev/snd/timer", O_RDONLY|O_NONBLOCK|O_CLOEXEC) = 14
fcntl(14, F_SETFD, FD_CLOEXEC)          = 0
ioctl(14, SNDRV_TIMER_IOCTL_PVERSION, 0x7ffde1b200ec) = 0
ioctl(14, SNDRV_TIMER_IOCTL_TREAD, 0x7ffde1b200f0) = 0
ioctl(14, SNDRV_TIMER_IOCTL_SELECT, 0x7ffde1b200f0) = -1 ENODEV (No such device)
close(14)                               = 0
stat("/nix/store/ndb29if274rmc8cc28n01zh5yw4nlh1m-alsa-lib-1.1.1/share/alsa/alsa.conf", {st_mode=S_IFREG|0444, st_size=9665, ...}) = 0
open("/dev/snd/controlC0", O_RDONLY|O_CLOEXEC) = 14
fcntl(14, F_SETFD, FD_CLOEXEC)          = 0
ioctl(14, SNDRV_CTL_IOCTL_CARD_INFO, 0x7ffde1b1fdc0) = 0
close(14)                               = 0
open("/dev/snd/timer", O_RDONLY|O_NONBLOCK|O_CLOEXEC) = 14
fcntl(14, F_SETFD, FD_CLOEXEC)          = 0
ioctl(14, SNDRV_TIMER_IOCTL_PVERSION, 0x7ffde1b200ec) = 0
ioctl(14, SNDRV_TIMER_IOCTL_SELECT, 0x7ffde1b200f0) = -1 ENODEV (No such device)
close(14)                               = 0
write(2, "ALSA lib pcm_direct.c:1165:(snd1"..., 64ALSA lib pcm_direct.c:1165:(snd1_pcm_direct_initialize_poll_fd) ) = 64
write(2, "unable to open timer 'hw:CLASS=3"..., 64unable to open timer 'hw:CLASS=3,SCLASS=0,CARD=0,DEV=0,SUBDEV=0') = 64
```
