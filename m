From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xlock missing after enabling xautolock
Date: Wed, 07 Aug 2019 13:07:53 +0000
Message-ID: <66187.c519088441@nixpkgs.nixlore.dev>
In-Reply-To: <66187@nixpkgs.nixlore.dev>
References: <66187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66187#issuecomment-519088441
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @WilliButz xautolock runs fine after [installing xlockmore](https://gitlab.com/victor-engmark/root/commit/fbad04d8cf6cd0ba8d6585d7c1a62313eecdc393); the only error in `systemctl --user status xautolock.service` is

I reckon that between the time you originally experienced the issue that xautolock does not lock after the specified time and the time you added `xlockmore` to your environment, the user service was actually started (maybe by a reboot or during debugging).
To make sure this is the case, you can remove xlockmore from your `environment.systemPackages` again and rebuild your system which should leave the functionality of xautolock unimpaired.

> I'm not sure why you're asking about these though; the problem AFAICT is simply that enabling xautolock is in itself not enough to have a functioning locker. I need to somehow realize that

This might be caused by what @ma27 mentioned above, that simple running a rebuild of your system is not sufficient to get the user service started. That would be unfortunate and needs to be looked into.

> 1. I need to install a locker (not easy to derive from just the fact that the screen goes black after 15 minutes but doesn't lock) and

You don't need to manually install the locker, because Nix takes care of placing it in the nix store when the package attribute in your system configuration is evaluated successfully.

> 2. if that locker is not xlockmore I will need to configure it (also not easy to derive unless you read the Nix module).

That is the case for every other distribution one would use xautolock on, because xautolock needs to be configured to use special lockers.

> I expect for many users (or 100% of non-programmers) the distinction between an "idle detector" like xautolock (which even has "lock" in the name) and a "locker" like xlockmore is about as academic as the difference between a desktop manager and a window manager, and that it would be helpful (as in, not necessarily theoretically or academically correct, but something which could possibly help adoption) to install the missing link when enabling xautolock but not specifying a custom locker command.

This seems to drift off from a bit from the actual issue. I understand that this was an unpleasant  experience but I also think that a user should not blindly activate services/modules or install packages without first informing themselves about their purpose or usage. In doing so they would be able to make that distinction quite easily.

> Would it for example be possible for the resolution of `${pkgs.xlockmore}` to fail if xlockmore is not installed? Is there a way to express this sort of relationship in an expression, to get a useful error message if the locker command does not exist because the required package is not installed?

The package is still not installed as known from other distributions/package managers.
In simplified terms the above expression in the xautolock module configuration causes nix to evaluate the attribute `pkgs.xlockmore`.
Assuming there is no such attribute or the evaluation would fail for some other reason, the evaluation of your whole system would also fail and therefore a rebuild with a broken package definition would not be possible.
Nix detects that your system depends on the `pkgs.xlockmore` attribute and therefore places its output, which includes the binary xlock, in the nix store. This is sufficient and there is no change to any user environment needed.
