From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pangomm: 2.42.0 -> 2.42.1
Date: Fri, 08 May 2020 06:02:07 +0000
Message-ID: <87074.c625648648@nixpkgs.nixlore.dev>
In-Reply-To: <87074@nixpkgs.nixlore.dev>
References: <87074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87074#issuecomment-625648648
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should have switched to meson:

```
	(https://ftp.gnome.org/pub/GNOME/sources/pangomm/2.42/pangomm-2.42.1.news)
	2.42.1 (stable):
	
	* Coverage: Ignore deprecations of pango functions
	  (so it can be used with the latest versions of pango)
	  (Kjell Ahlstedt)
	* Layout::get_lines(): Fix ownership of the GSList
	  (Kjell Ahlstedt)
	* pango/src/color.hg: Fix call to _CLASS_BOXEDTYPE_STATIC
	  (Chun-wei Fan) Merge request !10
	
	Build:
	* tools/gen_scripts: Update for non-source-dir builds
	  (Kjell Ahlstedt)
	* Add support for building pangomm with Meson
	  (Chun-wei Fan, Kjell Ahlstedt) Merge request !7, !10
	* meson.build: Check if .git is a directory or file
	  (Ting-Wei Lan) Merge request !8
	* NMake Makefiles: Allow builds from a GIT checkout
	  (Chun-wei Fan)
	* The fixed call to _CLASS_BOXEDTYPE_STATIC in color.hg
	  is necessary in order to use glibmm 2.64.0 or later,
	  combined with maintainer-mode in pangomm.

```
