From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbus: unable to reload configuration: Failed to open "/etc/dbus-1/system.conf"
Date: Thu, 15 Sep 2016 15:17:26 +0000
Message-ID: <16514.c247358572@nixpkgs.nixlore.dev>
In-Reply-To: <16514@nixpkgs.nixlore.dev>
References: <16514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16514#issuecomment-247358572
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar, this is how I see it:

1) the patch to the dbus package to install the unit files is safe and should be done no matter what IMHO

2) changing to socket activation is safe as well:
 a) people using machines without a need for dbus will not see it running
 b) users needing dbus will now have it guaranteed running without any odd x session startup scripts trying to detect and launch it

3) restarting dbus (socket or no socket-activation) is a bad idea no matter what. dbus itself will come up just fine but dbus spawned services will not restart.

4) the patch to the dbus services so they use absolute names to configuration files instead of using the `--system` and `--session` argument is safe as well.

So that leaves the case of the upgrade and the odd error due to `/etc/dbus-1/system.conf`. I haven't been able to replicate it with item 4 applied, but no guarantees from here.

I think, that we should no matter what do 1 and 4. They are self-contained without sideeffects.

Item 2 can be hidden behind a configuration option that defaults to the old behaviour if you want.

Item 3 cannot be addressed the way I see it.

If you want me to split up this PR into multiple PRs ("safe" and non-safe) I can do that Friday (UTC+8 here).
