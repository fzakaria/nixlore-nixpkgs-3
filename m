From: "reinhardt" <reinhardt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hamster does not start
Date: Mon, 07 Aug 2017 06:43:10 +0000
Message-ID: <27498.c320581859@nixpkgs.nixlore.dev>
In-Reply-To: <27498@nixpkgs.nixlore.dev>
References: <27498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27498#issuecomment-320581859
X-GitHub-Login: reinhardt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have `gnome2.GConf` in my `dbus.packages`. Changing it to `gnome3.gconf` and/or adding `hamster-time-tracker` does not solve the problem.

I noticed that the `PYTHONPATH=...` is actually unnecessary. As long as I run hamster-service in the nix-shell it works. Outside it fails.

I also noticed that `bin/.hamster-wrapped` has a line that calls `site.addsitedir()` for a bunch of paths, including the pygobject and dbus-python site-packages directories. This line does not seem to come from upstream (see https://github.com/projecthamster/hamster/blob/master/src/hamster-cli) but from wrapPython. `lib/hamster-time-tracker/hamster-service` does not have this line. Could that be the problem, i.e. does wrapPython need to be run on the scripts in the lib dir as well as the bin dir?
