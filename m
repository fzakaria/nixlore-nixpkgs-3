From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] accounts-daemon service, fix gnome-shell, add libgnomekbd, musicbrainz5, sushi, gnome-contacts
Date: Tue, 08 Apr 2014 22:40:04 +0000
Message-ID: <2153.c39910545@nixpkgs.nixlore.dev>
In-Reply-To: <2153@nixpkgs.nixlore.dev>
References: <2153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2153#issuecomment-39910545
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wrapped evolution-calendar-factory and gnome-contacts-search-provider. Removed desktop/gnome-dictionary. Added environment.gnome3.excludePackages.
I'm in doubt on whether the `difference` function should stay in lib/lists.nix or in gnome3.nix for now.

at-spi2-core spits this warning at startup, probably because it starts before gnome-session, and the service has no activation: `org.a11y.atspi.Registry[11663]: ** (at-spi2-registryd:11666): WARNING **: Failed to register client: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.gnome.SessionManager was not provided by any .service files`

So far this is the only noteworthy warning in the logs.
