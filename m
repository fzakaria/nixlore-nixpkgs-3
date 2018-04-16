From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rebuild causes sudo to be required to adjust screen brightness
Date: Mon, 16 Apr 2018 21:56:40 +0000
Message-ID: <14168.c381763106@nixpkgs.nixlore.dev>
In-Reply-To: <14168@nixpkgs.nixlore.dev>
References: <14168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14168#issuecomment-381763106
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, GNOME Shell is using DBus to call `org.gnome.SettingsDaemon.Power.Screen` interface. The interface is provided by `${gnome3.gnome-settings-daemon}/libexec/gsd-power` but it is just a program ran by [XDG autostart](https://specifications.freedesktop.org/autostart-spec/autostart-spec-latest.html), not a systemd service, so it is not restarted when the service is updated. This might fix that: https://bugzilla.gnome.org/show_bug.cgi?id=758413

**Edit:** I tried killing `gsd-power` but it killed my session.
