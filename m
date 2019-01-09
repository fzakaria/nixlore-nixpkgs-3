From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dconf-0.30.1.drv fails to build with linker error on macOS
Date: Wed, 09 Jan 2019 23:18:44 +0000
Message-ID: <53307.c452906355@nixpkgs.nixlore.dev>
In-Reply-To: <53307@nixpkgs.nixlore.dev>
References: <53307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53307#issuecomment-452906355
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like we need to compile glib with Cocoa:

1. https://gitlab.gnome.org/GNOME/glib/blob/2.58.2/gio/meson.build#L412
2. https://gitlab.gnome.org/GNOME/glib/blob/2.58.2/meson.build#L633
