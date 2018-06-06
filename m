From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdk-pixbuf: fix loader.cache on darwin
Date: Wed, 06 Jun 2018 16:50:24 +0000
Message-ID: <41559.c395138040@nixpkgs.nixlore.dev>
In-Reply-To: <41559@nixpkgs.nixlore.dev>
References: <41559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41559#issuecomment-395138040
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I "built on platform(s): macOS", "tested compilation of `gdk_pixbuf`, `gtk2` (reported to fail in #41314)", and manually checked that `loader.cache` was empty (except comments) before this PR and now it looks like `loader.cache` on Linux. The only issue with the meson build that I noticed is `.dylib` loader extensions unexpected by module loader: https://gitlab.gnome.org/GNOME/gdk-pixbuf/blob/2.36.12/gdk-pixbuf/queryloaders.c#L41, https://developer.gnome.org/glib/stable/glib-Dynamic-Loading-of-Modules.html#G-MODULE-SUFFIX:CAPS
