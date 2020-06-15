From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suspend to RAM doesn't work with NVidia Prime / Thinkpad P1 Gen2
Date: Mon, 15 Jun 2020 02:04:57 +0000
Message-ID: <73494.c643864085@nixpkgs.nixlore.dev>
In-Reply-To: <73494@nixpkgs.nixlore.dev>
References: <73494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73494#issuecomment-643864085
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still does not work for me, even with these patches applied on top of 20.03 in order:

* #86094
* #77054
* #73530

In both the new offload mode, and before in sync mode, do I get a black screen in Xorg when resuming from standby. I'm pretty sure the screen is fully off, that is no backlight is on (it it turns on when resuming, showing a white caret on black in the top left for 1 second, then turns fully black; it turns on when switching to the a virtual terminal, and back of when switching back to Ctrl+Alt+F7). I then have to switch to the virtual terminal with Ctrl+Alt+F1, and restart Xorg with `sudo systemctl restart display-manager`. Of course that loses my desktop session.

I also tried with adding `"modesetting"` to `services.xserver.videoDrivers = [ "modesetting" "nvidia" ];` and `hardware.nvidia.modesetting.enable = true`. The nely added `nvidia-resume.service` runs thorough successfully according to `journalctl` output, but it doesn't help.

I'm using `ligthdm` with `services.xserver.displayManager.defaultSession = "i3+xfce";`.

@eadwu is this working for you?

(I also want to point out the "no longer works" from the issue description; this worked for me before, but broke recently, perhaps with the upgrade to 20.03.)
