From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fractal panics at runtime
Date: Sat, 03 Aug 2019 14:04:35 +0000
Message-ID: <65843.c517927075@nixpkgs.nixlore.dev>
In-Reply-To: <65843@nixpkgs.nixlore.dev>
References: <65843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65843#issuecomment-517927075
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok so we need to manually add
* https://gitlab.gnome.org/GNOME/gtk/blob/gtk-3-24/configure.ac#L522


to the `CFLAGS` because you can't do this in meson.

For glib we should also do
* https://gitlab.gnome.org/GNOME/glib/blob/master/meson.build#L217

I guess it makes sense that this won't happen since we've switched to `plain` buildtype.
That's for when you want the most control over these types of things.
