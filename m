From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] glib,gtk: correct CLAGS for plain buildtype
Date: Sun, 04 Aug 2019 13:42:31 +0000
Message-ID: <65850.c518004829@nixpkgs.nixlore.dev>
In-Reply-To: <65850@nixpkgs.nixlore.dev>
References: <65850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65850#issuecomment-518004829
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like we should do `G_DISABLE_CAST_CHECKS` in `gnome-settings-daemon` too
* https://gitlab.gnome.org/GNOME/gnome-settings-daemon/blob/master/meson.build#L74

**Edit**: GNOME 3.34 we might want to set this
* https://gitlab.gnome.org/GNOME/gnome-shell/blob/3.33.4/meson.build#L169
