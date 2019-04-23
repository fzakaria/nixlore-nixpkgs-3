From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon session crash after lock or suspend with multi-monitors
Date: Tue, 23 Apr 2019 14:40:09 +0000
Message-ID: <60082.c485832010@nixpkgs.nixlore.dev>
In-Reply-To: <60082@nixpkgs.nixlore.dev>
References: <60082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60082#issuecomment-485832010
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>That's a multi-monitor setup if I'm not mistaken?

yes. it's a thinkpad on a docking station with 2 external displays.

this strange thinkpad has also a dedicated radeon GPU, but it has worse performance than the integrated intel gpu when open source drivers are used, so it's ok it is not used. but that might also cause trouble...

```
Apr 23 16:30:49 ethmoid kernel: [drm] ring test on 0 succeeded in 1 usecs
Apr 23 16:30:49 ethmoid kernel: [drm] ring test on 1 succeeded in 1 usecs
Apr 23 16:30:49 ethmoid kernel: [drm] ring test on 2 succeeded in 1 usecs
Apr 23 16:30:49 ethmoid kernel: [drm] ring test on 3 succeeded in 4 usecs
Apr 23 16:30:49 ethmoid kernel: [drm] ring test on 4 succeeded in 4 usecs
Apr 23 16:30:49 ethmoid kernel: [drm] ib test on ring 0 succeeded in 0 usecs
Apr 23 16:30:49 ethmoid kernel: [drm] ib test on ring 1 succeeded in 0 usecs
Apr 23 16:30:49 ethmoid kernel: [drm] ib test on ring 2 succeeded in 0 usecs
Apr 23 16:30:49 ethmoid kernel: [drm] ib test on ring 3 succeeded in 0 usecs
Apr 23 16:30:49 ethmoid kernel: [drm] ib test on ring 4 succeeded in 0 usecs
Apr 23 16:30:49 ethmoid kernel: [drm] Radeon Display Connectors
Apr 23 16:30:49 ethmoid kernel: iwlwifi 0000:05:00.0 wlp5s0: renamed from wlan0
Apr 23 16:30:49 ethmoid kernel: [drm] Initialized radeon 2.50.0 20080528 for 0000:02:00.0 on minor 1
Apr 23 16:30:50 ethmoid kernel: [drm] amdgpu kernel modesetting enabled.
Apr 23 16:30:50 ethmoid kernel: vga_switcheroo: detected switching method \_SB_.PCI0.GFX0.ATPX handle
Apr 23 16:30:50 ethmoid kernel: ATPX version 1, functions 0x00000033
Apr 23 16:30:50 ethmoid kernel: ATPX Hybrid Graphics
```

>Have you tried switching to a tty with the shortcut?

that works. then i can also go back and login again, to a new session.

>how exactly a session is locked

shortcut or menu in upper right

>how it was suspended

menu

>how it's unlocked

only way is to go to a tty and back to tty 7, then you can login

>how you resumed

when hit ENTER, the login screen appears. again login 3 times to new session. moving and clicking mouse does nothing
