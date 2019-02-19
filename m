From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: notify-osd cannot send message
Date: Tue, 19 Feb 2019 09:33:40 +0000
Message-ID: <55817.c465056970@nixpkgs.nixlore.dev>
In-Reply-To: <55817@nixpkgs.nixlore.dev>
References: <55817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55817#issuecomment-465056970
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patching [this](https://gitlab.gnome.org/GNOME/glib/blob/aa6aa8b5e4547d688748d2bbb9634f6575c1789c/gio/gsettingsbackend.c#L980-981) should be enough and the issue can be fixed by adding `programs.dconf.enable = true;` to `configuration.nix`.

Fixing it will unlock [this](https://gitlab.gnome.org/GNOME/glib/blob/aa6aa8b5e4547d688748d2bbb9634f6575c1789c/gio/gsettings.c#L590) or [this](https://gitlab.gnome.org/GNOME/glib/blob/aa6aa8b5e4547d688748d2bbb9634f6575c1789c/gio/gsettings.c#L595) which requires much more involved fix – either adding `wrapGAppsHook` to dependencies of the application, or patching the schema path into the library causing the issue (necessary for plug-ins). We should probably first finish https://github.com/NixOS/nixpkgs/pull/43150 and link there from the messages once it is done.
