From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbus service: use /etc/dbus-1 for configuration
Date: Wed, 01 Feb 2017 13:51:43 +0000
Message-ID: <22343.c276661778@nixpkgs.nixlore.dev>
In-Reply-To: <22343@nixpkgs.nixlore.dev>
References: <22343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22343#issuecomment-276661778
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar Yes, I think it is better not to have twice the (nearly) same file. What still bothers me is

1. Relying on the default path of `/run/current-system/**sw**/share/dbus-1/system.conf` is crappy. That path is a bundle of all the reachable system packages. You could even have a conflict for that path between two versions of dbus. Who knows what version will win ?
2. relying on the default setting for --system and --session, especially knowing where it comes from, seems a bad idea. From online manuals, I understood that `[the] --session option is equivalent to "--config-file=/etc/dbus-1/session.conf"` but now I is clear that `[the] --session option is equivalent to "--config-file=BDUS_DATADIR/dbus-1/session.conf"`. Maybe using an explicit path in the service config file would be better than relying on a default that may change in the future.

May I suggest to return to your initial solution, where the service is explicitly started with `--config-file=/etc/dbus-1/session.conf` ? It feels cleaner to me because 1) anyone reading `systemctl cat dbus` will know what file is really used by dbus and 2) anyone looking at /etc/dbus-1 will see the files actually used by dbus, as expected (see https://github.com/NixOS/nixpkgs/pull/20871#issuecomment-276637355)
