From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/dbus: snapper CLI fails because of failed dbus system-service discovery
Date: Wed, 25 Sep 2019 09:28:53 +0000
Message-ID: <69404.c534936385@nixpkgs.nixlore.dev>
In-Reply-To: <69404@nixpkgs.nixlore.dev>
References: <69404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69404#issuecomment-534936385
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, in /etc/dbus-1/session.conf or system.conf do you see entries with snapper in it?

Yes, when I inspect test everything looks OK:
* ` /etc/dbus-1/session.conf` mentions snapper includes
* even `/etc/dbus-1/system.d` contains the snapper file.

> Perhaps try this commit 5e55f20? (in staging)

Unfortunately that commit does not resolve the problem. The snapper test is still broken on staging (broken at HEAD de034181c95b6ee3e1b7086e724e0808df0728dc, for 5e55f20 testing is broken in general since it can't find `/dev/vda`).

EDIT: cherry picking 5e55f20, to master does not resolve the problem either, still the same:
`Failure (org.freedesktop.DBus.Error.Spawn.ServiceNotFound)`
