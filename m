From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma tests are broken
Date: Thu, 23 Mar 2017 14:15:20 +0000
Message-ID: <24240.c288732283@nixpkgs.nixlore.dev>
In-Reply-To: <24240@nixpkgs.nixlore.dev>
References: <24240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24240#issuecomment-288732283
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem seems to be
```
machine# [   40.519201] systemd[896]: user@1000.service: Failed at step EXEC spawning /nix/store/c5j270pibypikcrsbp3f3mn700plwh1r-systemd-232/lib/systemd/systemd: Permission denied
```
I don't know what that means, but that's when everything starts crashing.

I cannot reproduce locally because some change in master since the last channel update broke QEMU. Evidently QEMU is only broken on my machines. I'm also running Plasma 5, so the problem map not exist outside the VM. I'm running something branched off of master, so I can't say with certainty.

Since I can't fix the Plasma tests, you can disable them to get a channel update.
