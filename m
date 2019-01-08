From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add GNOME Flashback support
Date: Tue, 08 Jan 2019 20:17:06 +0000
Message-ID: <47451.c452436966@nixpkgs.nixlore.dev>
In-Reply-To: <47451@nixpkgs.nixlore.dev>
References: <47451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47451#issuecomment-452436966
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For some strange reason, `gnome-flashback` needs to be added twice like this  `${gnome3.gnome-flashback}/share:${gnome3.gnome-flashback}/share/gsettings-schemas/gnome-flashback-3.28.0` otherwise its gsettings schemas will not be found (according to strace). Do you know why this might be?

Yes, this is normal. The schemas are looked up in `$XDG_DATA_DIRS/glib-2.0/schemas` and we move that directory to `share/gsettings-schemas/$name` to avoid conflicts of `gschemas.compiled`. Normally, `wrapGAppsHook` will take care of this.
