From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.36
Date: Wed, 04 Mar 2020 00:02:45 +0000
Message-ID: <81626.c594234596@nixpkgs.nixlore.dev>
In-Reply-To: <81626@nixpkgs.nixlore.dev>
References: <81626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81626#issuecomment-594234596
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Check if we really need to carry piperwire-0.2 in addition to pipewire-0.3 (gnome-remote-desktop needs 0.2, but mutter needs 0.3)

From what I have heard on IRC, Pipewire is supposed to be backwards compatible for consumers but not for producers. That would mean gnome-remote-desktop would not work with pipewire daemon. Hopefully, it will get updated soon.

> gnome-shell and librsvg no longer depends on libcroco. Gnome-shell pulls it in-tree, and librsvg now uses servo's css crate. Consider dropping libcroco, as there's now only one nodejs package which needs it.

I remember looking into this when https://people.gnome.org/~federico/blog/moving-gnome-shell-styles-to-rust.html was published. The dependency chain is as follows: `joplin` → `sharp` (npm library) → `libvips` → `librsvg` → `libcroco`. `joplin` should not really depend on anything but `libvips`. **Edit:** Will be handled in https://github.com/NixOS/nixpkgs/pull/81664. Also forgot to mention that Inkscape also vendors libcroco fork.
