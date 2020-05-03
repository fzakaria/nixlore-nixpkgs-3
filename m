From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] Gnome 3.36.2
Date: Sun, 03 May 2020 18:11:35 +0000
Message-ID: <86661.c623155220@nixpkgs.nixlore.dev>
In-Reply-To: <86661@nixpkgs.nixlore.dev>
References: <86661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86661#issuecomment-623155220
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

VTE: https://gitlab.gnome.org/GNOME/vte/-/compare/0.60.1...0.60.2
gnome-terminal: https://gitlab.gnome.org/GNOME/gnome-terminal/-/compare/3.36.1.1...3.36.2
gnome-contacts: https://gitlab.gnome.org/GNOME/gnome-contacts/-/compare/3.36...3.36.1
accercise: https://gitlab.gnome.org/GNOME/accerciser/-/compare/3.36.0...3.36.1

Changes look mostly okay.

Things I need to check:

- Geary
	- [ ] Client library now installed to private lib sub-directory
        - https://gitlab.gnome.org/GNOME/geary/-/commit/afaa66869471f264897e42ce75fff56a261b3a96
        - `result/lib/geary/plugins/desktop-notifications/libdesktop-notifications.so` and `result/lib/geary/plugins/notification-badge/libnotification-badge.so` also depend on `libgeary-client.so` but it is not in rpath (checked with `ldd`)
        - possibly still works at runtime thanks to rpath inheritance but we should fix it
	- [x] Allow downstream packagers set their package's version number
        - https://gitlab.gnome.org/GNOME/geary/-/commit/6ef132278864c784e0fe0f1e41d95df34f3363ff
        - we do not need that
- Nautilus
	- [x] Fix content type detection when opening files from remote locations – possible fix for an issue reported in nixpkgs
        - https://gitlab.gnome.org/GNOME/nautilus/-/commit/7c4750b745e12ea6a2e5d9b875688e78ce50e092
        - The nixpkgs issue seems to be unrelated: https://github.com/NixOS/nixpkgs/issues/70236#issuecomment-538376410
- eog
	- [ ] [#124](https://gitlab.gnome.org/GNOME/eog/issues/124), eog 3.36 cannot open HEIF files via gdk-pixbuf loader (Felix Riemann)
        - Looks like we would need to build libheif with gdk-pixbuf support
        - and then we get to enjoy the conflict of librsvg and libheif over `GDK_PIXBUF_MODULE_FILE`
        - https://github.com/strukturag/libheif/blob/38240544dfdfd121b8205b5d34e76ad30716d6e8/configure.ac#L156-L169
- gnome-calendar
	- [ ] Introduce a new engine
