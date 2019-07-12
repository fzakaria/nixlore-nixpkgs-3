From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resolvconf service: init
Date: Fri, 12 Jul 2019 03:01:20 +0000
Message-ID: <62955.c510726570@nixpkgs.nixlore.dev>
In-Reply-To: <62955@nixpkgs.nixlore.dev>
References: <62955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62955#issuecomment-510726570
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to get rid of as many activation scripts as possible and the current resolvconf snippet was making my head hurt, so I went looking and found this PR. I think your approach brings more clarity to these modules. I like it! I do have some questions though.

It doesn't appear to me that removing `resolvconf.conf` actually disables resolvconf. If anything calls openresolv's resolvconf, in the absence of a config file, it'll just default to running the `libc` subscriber which will overwrite `/etc/resolv.conf`. So either we have to be super careful about making sure that nothing else on the system will invoke resolvconf, or maybe we should write out a config file that just has `libc = NO` in it.

I'm skeptical about the commands in `system.activationScripts.resolved`, which were in `system.activationScripts.resolvconf` before your patch. I couldn't figure out if they were useful before, but it seems to me that they definitely serve no purpose after your changes. If `resolved` is enabled, then it symlinks `/etc/resolv.conf`, which is supposed to disable `resolvconf`. Therefore there's no point in messing around with `/run/resolvconf` in that case, right?

As far as I can tell, `system.activationScripts.resolvconf` does not depend on anything in `/var`, so it shouldn't ask to be ordered after the "var" activation snippet. (The snippet before your patch didn't need it either, I think.)

But is there any way we could avoid invoking resolvconf during activation? I think it might work to create a oneshot service with `RestartTriggers = [ config.environment.etc."resolvconf.conf".source ]` and `ExecStart = "${pkgs.openresolv}/bin/resolvconf -u"`... or something like that, maybe?

The new assertion in `rdnssd.nix` has a somewhat misleading message, since after this patch NetworkManager never manages `/etc/resolv.conf` by itself.

Okay, that's all I have brain for at the moment. I hope this was helpful and I'll try to keep an eye on this PR.
