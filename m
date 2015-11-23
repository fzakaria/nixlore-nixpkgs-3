From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Modemmanager systemd service missing?
Date: Mon, 23 Nov 2015 11:45:31 +0000
Message-ID: <11197.c158912554@nixpkgs.nixlore.dev>
In-Reply-To: <11197@nixpkgs.nixlore.dev>
References: <11197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11197#issuecomment-158912554
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@spinus maybe redshift checks for the existence of the dbus path, instead of calling it directly?

Btw for all those cases where the dbus api is not called, you can just add a `wantedBy = [ "multi-user.target" ];` in the respective service. Auto activation is a good thing for not cluttering up the system, so it's up to the apps using those services. For example on my system modem-manager always activates because gnome-shell calls the dbus api.

If you have evidence that the dbus api is indeed called, and that the service does not start, feel free to reopen this issue. Closing for now.
