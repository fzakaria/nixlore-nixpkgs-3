From: "codeiimon" <codeiimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hide boot messages when plymouth is enabled
Date: Sun, 28 Jul 2024 09:26:22 +0000
Message-ID: <32556.c2254434806@nixpkgs.nixlore.dev>
In-Reply-To: <32556@nixpkgs.nixlore.dev>
References: <32556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32556#issuecomment-2254434806
X-GitHub-Login: codeiimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was having a similar issue and just wanted to post my solution to this (Tho I am a newbie, so take this with caution). I'm currently using grub on an intel system and could only get plymouth to show on system shutdown but not on system boot. What fixed it for me was add the 'i915' kernel module to my initrd.kernalModules like so:

`boot.initrd.kernelModules = [ "i915" ];`

What led me to the answer was this reddit post linked [here](https://www.reddit.com/r/archlinux/comments/i7ag9a/comment/g10sduf/).

Also, I'm not sure if this is necessary, but I also added these lines of code to hide logs on boot:

```
boot.initrd.verbose = false;
boot.consoleLogLevel = 0;
boot.kernelParams = [
        "quiet"
        "splash"
        "boot.shell_on_fail"
        "i915.fastboot=1"
        "loglevel=3"
        "rd.systemd.show_status=false"
        "rd.udev.log_level=3"
        "udev.log_priority=3"
];
```
