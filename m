From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd user services are not stopped automatically
Date: Sun, 18 Aug 2019 09:22:49 +0000
Message-ID: <65462.c522305518@nixpkgs.nixlore.dev>
In-Reply-To: <65462@nixpkgs.nixlore.dev>
References: <65462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65462#issuecomment-522305518
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are probably more module affected by this problem, but these are the ones I have tested.

In fact, every module which uses `systemd.user.services.<service-name>` is affected by this.

> If you have any pointers on how to fix this, I would love to create a PR!

I had a look at this about a year ago, but didn't manage to create a proper fix. You may want to have a look at `switch-to-configuration.pl` (`./nixos/modules/system/activation/switch-to-configuration.pl`) which activates a new nixos configuration and deals with changed systemd units (e.g. reloads/restarts modified ones and starts newly added units).

On a recent master (f217c3b6fe2066518ac1f0429d3bb2fe1346e5c3) all system-wide units are queried in this script in line 71 by loading those using dbus (`Net::DBus->system->get_service("org.freedesktop.systemd1")->get_object("/org/freedesktop/systemd1");`).

It seems as systemd stores and manages user units somehow differently, but I didn't manage to find a proper way to load those for each active user as well..

I'm pretty sure that this is the biggest issue, the reload/restart/whatever logic in this script should be reusable for user units as well. The only thing to keep in mind is that it's probably harmful to restart *all* changed user units (as you don't want X to restart after most nixos configuration changes).

Does this help a little bit?
