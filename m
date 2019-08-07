From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xlock missing after enabling xautolock
Date: Wed, 07 Aug 2019 07:04:52 +0000
Message-ID: <66187.c518969155@nixpkgs.nixlore.dev>
In-Reply-To: <66187@nixpkgs.nixlore.dev>
References: <66187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66187#issuecomment-518969155
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Ma27 Which "it" works perfectly? Does it install xlock so that locking the screen works?

The VM with the configuration I posted above worked as I'd expect it: after a configured time of inactivity, `xlock` is started and locks the screen, although it's not "installed" a.k.a. not linked into a directory which is in `$PATH`. The correct behavior is also confirmed in `nixos/tests/xautolock.nix`.

> xautolock runs fine after installing xlockmore; the only error in systemctl --user status xautolock.service is

As @WilliButz tried to explain yesterday, this is actually not necessary. Nix evaluates `${pkgs.xlockmore}` to the appropriate store path. Also Nix is smart enough to "detect" those references in expressions and ensures that the store path exists on your machine by either building `pkgs.xlockmore` or fetching it from a binary cache.

> That error is of course also in journalctl --user -eu xautolock.service, and there's also a few

I understand that you are currently experiencing an issue that is pretty frustrating. However I'm afraid that we can't precisely reason about what's happening in your setup without having the **complete** logs of the unit.

> I'm not sure why you're asking about these though; the problem AFAICT is simply that enabling xautolock is in itself not enough to have a functioning locker. I need to somehow realize that

It's not that easy though: when activating a new configuration, `nixos-rebuild` runs a script named `switch-to-configuration.pl`. This script detects newly activated or changed systemd units and reloads or restarts them. However this doesn't apply to [user units](https://wiki.archlinux.org/index.php/Systemd/User) such as `xautolock.service`.

What I'm trying to explain is that after the activation of the new system configuration it's not guaranteed by NixOS that the unit is already started.

> I need to install a locker (not easy to derive from just the fact that the screen goes black after 15 minutes but doesn't lock) and

Admittedly I'm still not entirely convinced that this actually true. You shouldn't need to install a new package if you already reference the store path. Additionally everything that's not a store path only works in a systemd unit when it's referenced in the unit's path variable. For instance, the following unit would break:

``` nix
{
  systemd.user.services.mylock = {
    wantedBy = [ "graphical-session.target" ];
    partOf = [ "graphical-session.target" ];
    script = ''
      xsecurelock
    '';
  };
}
```

When running `journalctl --user -u mylock`, you'd get an error like this:

```
Aug 07 08:53:30 hauptschuhle systemd[2666]: Started mylock.service.
Aug 07 08:53:30 hauptschuhle 9pps06jlz4yh2l7wxzgpbjq6nipr4ypz-unit-script-mylock-start[20832]: /nix/store/9pps06jlz4yh2l7wxzgpbjq6nipr4ypz-unit-script-mylock-start: line 2: xsecurelock: command not found
Aug 07 08:53:30 hauptschuhle systemd[2666]: mylock.service: Main process exited, code=exited, status=127/n/a
Aug 07 08:53:30 hauptschuhle systemd[2666]: mylock.service: Failed with result 'exit-code'.
```

Also, `xsecurelock` is installed on my system:

```
$ which xsecurelock
/run/current-system/sw/bin/xsecurelock
```

> if that locker is not xlockmore I will need to configure it (also not easy to derive unless you read the Nix module).

May I ask what you'd propose to improve that? In the end it's sufficient to reference any kind of executable (preferably a store path) like `${pkgs.mylocker}/bin/mylocker` which is a pretty common pattern when working with Nix.
