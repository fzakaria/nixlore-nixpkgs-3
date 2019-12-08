From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of gnome2 package set
Date: Sun, 08 Dec 2019 18:08:09 +0000
Message-ID: <39976.c562975876@nixpkgs.nixlore.dev>
In-Reply-To: <39976@nixpkgs.nixlore.dev>
References: <39976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39976#issuecomment-562975876
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `cinnamon-common`: if this is fork of gnome-common, it should not be needed for anything that was maintained in last five years.

- `gnome2.gtkdoc` is an alias of `gtk-doc`. 

- `cinnamon-session`: GConf appears to be optional https://github.com/linuxmint/cinnamon-session/blob/386284e1c7a743c8a8b4162d05fa9da8ed8fe04c/meson_options.txt, only used for GConf-conditional desktop files, which there should not be any. It supports GSettings as well.
