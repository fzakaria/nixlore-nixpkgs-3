From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbus: unable to reload configuration: Failed to open "/etc/dbus-1/system.conf"
Date: Wed, 29 Jun 2016 13:23:38 +0000
Message-ID: <16514.c229354098@nixpkgs.nixlore.dev>
In-Reply-To: <16514@nixpkgs.nixlore.dev>
References: <16514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16514#issuecomment-229354098
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've run a bisection and the culprits are indeed 60b3484 or 68a4a6d (same content).

BUT: The problem is in the upgrade path. `release-16.03` uses dbus-1.8, while `master` uses dbus-1.10. dbus-1.10 runs fine without `/etc/dbus-1/system.conf1, dbus-1.8 does not. While upgrading a running system, the config files get changed but dbus does not get restarted. When I restart dbus manually (not just reloading), the problems goes away.

I have seen other bug reports where too eager restarts of dbus caused other sorts of problems. How do we proceed?
