From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/slim: reintroduce
Date: Mon, 09 Dec 2019 23:07:11 +0000
Message-ID: <75389.c563481534@nixpkgs.nixlore.dev>
In-Reply-To: <75389@nixpkgs.nixlore.dev>
References: <75389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75389#issuecomment-563481534
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main issue with SLIM is that it does not integrate well with modern desktops like GNOME, Plasma or Sway. In particular:

* It is missing the ability to load session files from `$XDG_DATA_DIRS`, or some other way of loading desktop files from more than a single `sessiondir`. While we are currently linking upstream session files into a single tree, `$out/share/xsessions` and `$out/share/wayland-sessions` will always be different directories (session type is determined from the directory name).
* Wayland sessions are not supported.
* Desktop environments are moving towards using [systemd for starting sessions](https://blogs.gnome.org/laney/2018/06/26/starting-sessions-with-systemd/), and without upstream, adding support would fall on us.

It is misleading when a software with limited and frozen feature set is advertised as an alternative to modern maintained DMs. In order for SLIM to get back to tree, it should be de-emphasized in the documentation, and users should be warned about its state of development and supported features.

Though, to be honest, LightDM module is not on par with SDDM and GDM at the moment either (see e.g. https://github.com/NixOS/nixpkgs/issues/56342).
