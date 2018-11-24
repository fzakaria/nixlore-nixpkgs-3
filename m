From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Electron 3.0.5 crashes out with GLib-GIO-ERROR when launching open file dialog.
Date: Sat, 24 Nov 2018 16:53:25 +0000
Message-ID: <50985.c441380740@nixpkgs.nixlore.dev>
In-Reply-To: <50985@nixpkgs.nixlore.dev>
References: <50985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50985#issuecomment-441380740
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Electron now uses GTK3, which requires `${gtk3}/share/gsettings-schemas/${gtk3.name}` and `${gsettings-desktop-schemas}/share/gsettings-schemas/${gnome3.gsettings-desktop-schemas.name}` in `XDG_DATA_DIRS`. Adding `wrapGAppsHook` to `nativeBuildInputs` will do that for you.
