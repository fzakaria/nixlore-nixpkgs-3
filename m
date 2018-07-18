From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing for multiple users
Date: Wed, 18 Jul 2018 03:26:35 +0000
Message-ID: <31826.c405797247@nixpkgs.nixlore.dev>
In-Reply-To: <31826@nixpkgs.nixlore.dev>
References: <31826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31826#issuecomment-405797247
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have a few different scenarios here:

1. Run as a system-wide "single user" through a systemd *system* unit. This should only be the case when specifically enabled (the ```cfg.enable``` case). Should default to false.
2. Run for all interactive users by default through a systemd *user* unit. One example for this is dbus that we want to have available for everybody but probably not the case for emacs/syncthing. This would be a "system vs user run mode" that defaults to "system".
3. Available to run for interactive users through a systemd *user* unit. This would be the ```cfg.install``` option.

Some thought really needs to go into the best way of structuring this.
