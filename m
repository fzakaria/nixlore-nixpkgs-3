From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] connman-notify: 2014-06-23 -> 2019-10-05
Date: Wed, 27 Nov 2019 17:25:16 +0000
Message-ID: <74321.r323839118@nixpkgs.nixlore.dev>
In-Reply-To: <74321@nixpkgs.nixlore.dev>
References: <74321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74321#pullrequestreview-323839118
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This uses gobject-introspection
* https://gitlab.com/wavexx/connman-notify/blob/master/connman-notify#L10

So we need to add `gobject-introspection` to `nativeBuildInputs` for the setup hook, `wrapGAppsHook` and lastly `glib` to `buildInputs`.

Other things are in the GNOME manual:
* https://nixos.org/nixpkgs/manual/#ssec-gnome-hooks (strictDeps in python)
* https://nixos.org/nixpkgs/manual/#ssec-gnome-common-issues (double wrappers python example)
