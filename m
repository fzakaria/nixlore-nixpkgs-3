From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/display-managers: Use dbus socket unit shipped by upstream
Date: Wed, 20 May 2020 02:21:30 +0000
Message-ID: <88101.c631194204@nixpkgs.nixlore.dev>
In-Reply-To: <88101@nixpkgs.nixlore.dev>
References: <88101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88101#issuecomment-631194204
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't set `$DBUS_SESSION_BUS_ADDRESS`, which ends up breaking `gnome3` pinentry for me.

Manually running `systemctl --user restart [dbus.service|dbus.socket]` makes pinentry work when signing with gpg but calling the executable directly seems to be broken still (if it wasn't suppose to).
