From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus: don't search for units in current-system
Date: Mon, 13 Feb 2017 20:46:00 +0000
Message-ID: <22354.c279516720@nixpkgs.nixlore.dev>
In-Reply-To: <22354@nixpkgs.nixlore.dev>
References: <22354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22354#issuecomment-279516720
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that this is not the end of the story, but at least it helped to uncover an old bug :D

Currently it manifests itself as inability to start services as `root`. After investigation in the dbus source code this is my prelimitary understanding: the reason is that `dbus-daemon-launch-helper` uses hardcoded `service.conf` path and a trimmed version of configuration parser which doesn't support `<include>`. Therefore we don't have `system-local.conf` included for purposes of this helper. The problem was masked before because datadir was set to `/run/current-system/sw/share`, so dbus services that were installed into environment worked fine. It was still broken though because that didn't work for `services.dbus.packages`.

The first strategy that comes to mind is to set `datadir` to `/etc` and place there specially modified `system.conf` which contains all `<include>`s by itself. I'll try to implement this -- sadly this will cause another dbus rebuild. I'll also make sure to comment this so we remember this problem later. Sorry for the trouble!
