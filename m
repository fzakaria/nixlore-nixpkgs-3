From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plymouthd consumes 60% CPU on one core
Date: Sat, 12 Oct 2019 22:15:46 +0000
Message-ID: <71034.c541365791@nixpkgs.nixlore.dev>
In-Reply-To: <71034@nixpkgs.nixlore.dev>
References: <71034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71034#issuecomment-541365791
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @hedning I've been running this with plymouth and haven't noticed such an issue.

@flokli is using lightdm, doesn't seem like gdm is affected.

So tested in a VM and apparently `lightdm` + `plymouth` never reaches a proper system running state (`systemctl status`). `lightdm` alone reaches a proper state.

Things hang on `plymouth-quit-wait.service` getting stuck in `starting` (not seeing the cpu issue).

Removing the conflict between `display-manager` and `plymouth-quit` solves the issue.

I think this is what's happening: 
- `plymouth-quit-wait` starts up, waiting for `plymouth-quit` to run
- `lightdm` starts up
- `plymouth-quit` can't start, it conflicts with `lightdm`
- `plymouth-quit-wait` keeps waiting on `plymouth-quit` to kill plymouthd

(Adding `display-manager` after `plymouth-quit` doesn't help, I'm guessing that's just ignored due to the conflict).

[GDM kills plymouth itself](https://github.com/gnome/gdm/blob/master/daemon/gdm-manager.c#L1541) resolving the problem.
