From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] plasma-5: 5.14.5 -> 5.15.2
Date: Sun, 07 Apr 2019 07:07:19 +0000
Message-ID: <55650.c480565112@nixpkgs.nixlore.dev>
In-Reply-To: <55650@nixpkgs.nixlore.dev>
References: <55650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55650#issuecomment-480565112
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This got to master now and [the plasma test](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.plasma5.x86_64-linux) fails now.  I suspect it's related to this update.  In logs I newly see:
```
machine# [   38.594152] xsession[860]: /nix/store/mrwhgj95xjainwmp9dld9hzb1i8dm0jj-plasma-workspace-5.15.2-bin/bin/startkde: line 347: xmessage: command not found
```
but that one just disappeared when I added `xorg.xmessage` into test's `systemPackages` and did _not_ fix the test, so these new lines seem closer to the cause
```
machine# [   38.561610] xsession[860]: /nix/store/mrwhgj95xjainwmp9dld9hzb1i8dm0jj-plasma-workspace-5.15.2-bin/bin/startkde: line 342: /nix/store/4p630wybyrzrggmjb5hm6c6nr19wq4g9-plasma-workspace-5.15.2/lib/libexec/kf5/start_kdeinit_wrapper: No such file or directory
machine# [   38.581609] xsession[860]: startkde: Could not start kdeinit5. Check your installation.
```
Any ideas?
