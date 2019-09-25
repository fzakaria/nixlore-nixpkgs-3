From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/dbus: snapper CLI fails because of failed dbus system-service discovery
Date: Wed, 25 Sep 2019 10:55:29 +0000
Message-ID: <69404.c534967297@nixpkgs.nixlore.dev>
In-Reply-To: <69404@nixpkgs.nixlore.dev>
References: <69404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69404#issuecomment-534967297
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starting `snapperd` manually works fine without any errors or even warnings.

To add some more details of the bug itself: after running a command on the cli (and fail) the journal shows:
```is
dbus-daemon: [system] Activating service name='org.opensuse.Snapper' requested by ':1.18' (uid=0 ...)
dbus-daemon: [system] Activated service 'org.opensuse.Snapper' failed: Bus name not found in systems service directory
````
I can not see any reason why dbus can not find the service but I can really pin down that error to this one commit ccd8421dc9da745c2d44013e8f9eccd78cdf5bdc. This changes if it runs or not. Could this be a bug in dbus which is triggered by removing `--datadir=/etc` from the `configureFlags`?
