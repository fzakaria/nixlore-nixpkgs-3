From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: fix #85694
Date: Sun, 17 May 2020 09:55:38 +0000
Message-ID: <87985.c629771901@nixpkgs.nixlore.dev>
In-Reply-To: <87985@nixpkgs.nixlore.dev>
References: <87985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87985#issuecomment-629771901
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having a hard time reproducing the failure,  I just reinstalled this PR to run some debugging and it seems to work. I'm curious what you did in the VM, because i can't figure out what is different. The one thing I noticed (which I can open a separate issue for) is that xpra seems to not shut down cleanly, requiring killing the process to get it to start on the same DISPLAY.

1. xpra start :100 
2. xpra list
3. xpra stop :100 
4. xpra list
5. xpra start :100
6. cat /run/user/1000/xpra/:100.log 
```
2020-05-17 02:50:22,214 cannot use uinput for virtual devices:
2020-05-17 02:50:22,214  [Errno 19] Failed to open the uinput device: No such device
(EE)
Fatal server error:
(EE) Server is already active for display 100
        If this server is no longer running, remove /tmp/.X100-lock
        and start again.
(EE)
(EE)
Please consult the The X.Org Foundation support
         at http://wiki.x.org
 for help.
(EE)
2020-05-17 02:50:22,220
2020-05-17 02:50:22,220 Xvfb command has terminated! xpra cannot continue
2020-05-17 02:50:22,220  if the display is already running, try a different one,
2020-05-17 02:50:22,220  or use the --use-display flag
2020-05-17 02:50:22,220
```

The following works on my computer now:

1. pkill -9 -f xpra
2. xpra start :100
3. DISPLAY=:100 konsole
4. xpra attach :100

So this PR LGTM? Thanks for fixing this, this has been one of those packages that I've always missed working on NixOS.
