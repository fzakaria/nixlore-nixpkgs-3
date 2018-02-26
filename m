From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tmux "crashes???" when konsole tab is closed
Date: Mon, 26 Feb 2018 11:59:37 +0000
Message-ID: <35415.c368478179@nixpkgs.nixlore.dev>
In-Reply-To: <35415@nixpkgs.nixlore.dev>
References: <35415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35415#issuecomment-368478179
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe both enabling lingering and using systemd-run is needed?

cc https://github.com/NixOS/nixpkgs/issues/15798#issuecomment-222352494

Hmm, I tried this but it failed to start due to permissions?

```
Feb 26 05:52:42 gravity polkitd[8886]: Registered Authentication Agent for unix-process:9169:30559097 (system bus name :1.31 [/run/current-system/sw/bin/pkttyagent --notify-fd 5 --fallback], object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
Feb 26 05:52:42 gravity systemd[5382]: run-rff29cc1b2fea4c84ad8787b5f7c40649.scope: Failed to add PIDs to scope's control group: Permission denied
Feb 26 05:52:42 gravity systemd[5382]: run-rff29cc1b2fea4c84ad8787b5f7c40649.scope: Failed with result 'resources'.
Feb 26 05:52:42 gravity systemd[5382]: Failed to start /run/current-system/sw/bin/screen hydra.
```

Perhaps related: https://bbs.archlinux.org/viewtopic.php?id=227953

Is this really desirable default behavior? If so, should probably be mentioned in release notes....

From https://bbs.archlinux.org/viewtopic.php?pid=1724323#p1724323 possible hint:

> Ok, it seems that the distro package maintainer enabled systemd hybrid cgroup without kernel support.
