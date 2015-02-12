From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libdbus calls the wrong dbus-launch binary (was gnome-keyring-daemon[1898]: couldn't connect to dbus session bus)
Date: Thu, 12 Feb 2015 21:01:00 +0000
Message-ID: <4414.c74151822@nixpkgs.nixlore.dev>
In-Reply-To: <4414@nixpkgs.nixlore.dev>
References: <4414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4414#issuecomment-74151822
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm don't much like leaving the default libdbus referencing nonexistent dbus-launch.

Maybe it might at least try `/run/current-system/sw/bin/dbus-launch` (which exists by default on NixOS). I'm not even sure if for the semantics it's better to launch the system daemon or the version a a package was built against...
