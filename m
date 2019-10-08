From: "FeepingCreature" <FeepingCreature@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pulseaudio equalizer "qpaeq" has missing run-time dependencies
Date: Tue, 08 Oct 2019 15:33:53 +0000
Message-ID: <8384.c539571096@nixpkgs.nixlore.dev>
In-Reply-To: <8384@nixpkgs.nixlore.dev>
References: <8384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8384#issuecomment-539571096
X-GitHub-Login: FeepingCreature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this doesn't work for you anymore, you can copy the qpaeq script to your home folder and change `dbus.mainloop.pyqt5` to `dbus.mainloop.glib`, and `dbus.mainloop.pyqt5.DBusQtMainLoop(set_as_default=True)` to `dbus.mainloop.glib.DBusGMainLoop(set_as_default=True)`. As long as you have the dbus module loaded, this seems to work fine.
