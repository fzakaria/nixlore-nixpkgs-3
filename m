From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gimp3: init at 3.0.2
Date: Tue, 16 Mar 2021 01:12:05 +0000
Message-ID: <67576.c799868275@nixpkgs.nixlore.dev>
In-Reply-To: <67576@nixpkgs.nixlore.dev>
References: <67576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67576#issuecomment-799868275
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to latest `HEAD`, the following commits stood out to me:

- [x] [`e815c615e1`](https://gitlab.gnome.org/GNOME/gimp/-/commit/e815c615e1) ("icons: install switch-(on|off)-symbolic icons in GIMP's hicolor theme.", 2020-08-23)
	- custom icons seem to crash “new file” dialogue
	- adding adwaita fixes that
- [x] [`ecbc38f9e9`](https://gitlab.gnome.org/GNOME/gimp/-/commit/ecbc38f9e9) ("plug-ins, extension: goat-exercises becomes a GIMP extension.", 2020-10-08)
	- new extension format using metainfo?
	- is enabling/disabling bound to FS path or RDNS string?
		- the latter:
		  ```ShellSession
          $ cat ~/.config/GIMP/2.99/extensionrc
          # GIMP extensionrc

          (GimpExtension "org.gimp.extension.goat-exercises"
              (active no))
          ```
- [x] [`e77d9517f7`](https://gitlab.gnome.org/GNOME/gimp/-/commit/e77d9517f7) ("meson, autotools, CI: simplify plug-in binding build options.", 2020-10-12)
	- maybe we should avoid installing plug-ins on platforms where that language is unsupported?
- [ ] [`d4598ddefd`](https://gitlab.gnome.org/GNOME/gimp/-/commit/d4598ddefd) ("extensions: fix localization of the Python 3 goat exercise.", 2020-10-18)
	- `Gimp.locale_directory()` might be problematic for third-party plug-ins
		- maybe we could point it to the `symlinkJoin`ed tree if it does not already?
- [x] [`58b98b941f`](https://gitlab.gnome.org/GNOME/gimp/-/commit/58b98b941f) ("libgimpbase: remove case of plug-ins binaries directly under plug-ins/.", 2021-01-19)
	- need to check `gimpPlugins` for this. Though most will probably not be compatible anyway due to switch to GTK 3.
		- did that in 32d3da48bc4a
- [x] [`eae3d47e32`](https://gitlab.gnome.org/GNOME/gimp/-/commit/eae3d47e32) ("devel-docs, meson: g-ir-doc option to generate introspected API docs.", 2021-01-29)
	- they are currently not installed so we probably do not care at the moment
