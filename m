From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus: fix dconf dependency
Date: Tue, 24 Nov 2015 11:42:05 +0000
Message-ID: <11108.c159240381@nixpkgs.nixlore.dev>
In-Reply-To: <11108@nixpkgs.nixlore.dev>
References: <11108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11108#issuecomment-159240381
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman 
I now see that propagating dconf for the dbus service is useless.  thanks the explanation.

but in the case of gedit, as it dosen't wrapped with dconf in GIO_EXTRA_MODULES,
and only gnome3  module set it globally.  so, for wm and non-NixOS users,
just install dconf into profile is not enough, this variable have to be set manually.
(and I guess this gio module may having ABI issue with different version of glib)

How about split dconf into multiple outputs like debian does, eg: out (dconf-service), giomodules (libdconfsettings.so), then wrap all gsettings using apps with dconf:giomodules?
Also, in debian, gedit does depend on dconf-gsettings-backend through gsettings-desktop-schemas.
