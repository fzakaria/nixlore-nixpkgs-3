From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xlock missing after enabling xautolock
Date: Fri, 09 Aug 2019 03:29:54 +0000
Message-ID: <66187.c519763800@nixpkgs.nixlore.dev>
In-Reply-To: <66187@nixpkgs.nixlore.dev>
References: <66187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66187#issuecomment-519763800
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @WilliButz xautolock runs fine after [installing xlockmore](https://gitlab.com/victor-engmark/root/commit/fbad04d8cf6cd0ba8d6585d7c1a62313eecdc393); the only error in `systemctl --user status xautolock.service` is
> 
> I reckon that between the time you originally experienced the issue that xautolock does not lock after the specified time and the time you added `xlockmore` to your environment, the user service was actually started (maybe by a reboot or during debugging).
> To make sure this is the case, you can remove xlockmore from your `environment.systemPackages` again and rebuild your system which should leave the functionality of xautolock unimpaired.

You're right - removing xlockmore and rebuilding leaves xautolock running.

> > I'm not sure why you're asking about these though; the problem AFAICT is simply that enabling xautolock is in itself not enough to have a functioning locker. I need to somehow realize that
> 
> This might be caused by what @Ma27 mentioned above, that simple running a rebuild of your system is not sufficient to get the user service started. That would be unfortunate and needs to be looked into.

I believe this is the issue. To reproduce:

1. Change `service.xserver.xautolock.time` (in my case from being absent to `1`)
1. Run `sudo nixos-rebuild switch` successfully

At this point I would expect `journalctl --user-unit xautolock.service` to show a new set of

```
Stopping xautolock service...
Stopped xautolock service.
Started xautolock service.
```

lines, but it does not. I have to manually `systemctl --user restart xautolock.service`. On a related note there are a few instances of "xautolock.service: Current command vanished from the unit file, execution of the command list won't be resumed." in the journal - presumably this is caused by the xautolock executable being relocated to a different hash because of some Nix internals I don't understand.

> > 1. I need to install a locker (not easy to derive from just the fact that the screen goes black after 15 minutes but doesn't lock) and
> 
> You don't need to manually install the locker, because Nix takes care of placing it in the nix store when the package attribute in your system configuration is evaluated successfully.

You're absolutely right, I did not realize because

1. `xautolock` didn't lock yet and
1. `xlock` is not installed in a `$PATH` directory.

> > Would it for example be possible for the resolution of `${pkgs.xlockmore}` to fail if xlockmore is not installed? Is there a way to express this sort of relationship in an expression, to get a useful error message if the locker command does not exist because the required package is not installed?
> 
> The package is still not installed as known from other distributions/package managers.
> In simplified terms the above expression in the xautolock module configuration causes nix to evaluate the attribute `pkgs.xlockmore`.
> Assuming there is no such attribute or the evaluation would fail for some other reason, the evaluation of your whole system would also fail and therefore a rebuild with a broken package definition would not be possible.
> Nix detects that your system depends on the `pkgs.xlockmore` attribute and therefore places its output, which includes the binary xlock, in the nix store. This is sufficient and there is no change to any user environment needed.

Absolutely right, again. After both of your (plural) explanations I finally realized I was running right into an X-Y problem. Thank you so much for taking the time to explain in detail. It'll still take me a while to get used to how Nix works, but this is brilliant.

By the way, this is such a groundbreaking distro and friendly community that I decided to [contribute via Open Collective](https://opencollective.com/nixos?referral=54453) as of today. Thank you!
