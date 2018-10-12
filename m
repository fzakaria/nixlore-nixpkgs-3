From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3 loses contents of "default" profile
Date: Fri, 12 Oct 2018 23:26:32 +0000
Message-ID: <48255.c429488620@nixpkgs.nixlore.dev>
In-Reply-To: <48255@nixpkgs.nixlore.dev>
References: <48255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48255#issuecomment-429488620
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've encountered this (or a variation at least).

Logging out and then in will sometimes result in a gnome session with a bad PATH IIRC, this breaks any desktop files which depends on the Exec being in the path. I've never encountered it on first login, only after logging in on the console I think. I believe variables like XDG_DATA_DIRS looked correct.

I suspected it was a wayland issue, as I first saw the behavior after switching to my wayland branch. But I guess it only surfaced due to me logging in and out a lot.

Tried to trigger it in a VM using console/ssh log in and this seems to do the trick:
1. start a VM with gdm and gnome
3. start a gnome session from gdm
2. log in with ssh as the same user as the gnome session
4. log out from the gnome session (this can take a while for some reason)
5. log in again from gdm

This should result in a bad path variable. Looking up PATH in `/proc/pid/environ` I'm getting this (XDG_DATA_DIRS looks okay):
```
PATH=/nix/store/d4qqpjqisrrb4mpny4bap55i0f0pkcld-gdm-3.28.3/bin:/usr/local/bin:/usr/local/sbin:/usr/bin:/usr/sbin:/bin:/sbin
```

Logging out of the gnome session and then killing the ssh connection seems to fix the issue again. It looks like the ssh login needs to be active while logging out to trigger the issue.

So pretty strange.
