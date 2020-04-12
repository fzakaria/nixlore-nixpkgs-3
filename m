From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: transmission-remote-gtk missing icons
Date: Sun, 12 Apr 2020 07:52:25 +0000
Message-ID: <84983.c612578230@nixpkgs.nixlore.dev>
In-Reply-To: <84983@nixpkgs.nixlore.dev>
References: <84983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84983#issuecomment-612578230
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`HighContrast` icon theme comes from `gnome3.gnome-themes-extra` and it falls back to `Adwaita` for missing icons so you should have `gnome3.adwaita-icon-theme` installed as well (actually we should propagate it).

Another thing that could be possibly causing this is missing librsvg gdk-pixbuf loader but `transmission-remote-gtk` does contain `wrapGAppsHook` which ensures the loader is present.

Do you see any warnings when you run the program from console?
