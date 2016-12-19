From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Notifications not shown by default when using XFCE4
Date: Mon, 19 Dec 2016 13:28:48 +0000
Message-ID: <21266.c267963813@nixpkgs.nixlore.dev>
In-Reply-To: <21266@nixpkgs.nixlore.dev>
References: <21266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21266#issuecomment-267963813
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The description for the `services.dbus.packages`:

> Packages whose D-Bus configuration files should be included in the configuration of the D-Bus system-wide or session-wide message bus. Specifically, files in the following directories will be included into their respective DBus configuration paths: pkg/etc/dbus-1/system.d pkg/share/dbus-1/system-services pkg/etc/dbus-1/session.d pkg/share/dbus-1/services

... appears to confirm that requirement. Maybe this was changed at some point?

If this is indeed the issue, I expect many more packages will be affected, and there should probably be some kind of scan done to find other packages that a) produce DBus configuration but b) are not added to `services.dbus.packages`.
