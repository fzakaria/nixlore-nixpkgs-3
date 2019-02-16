From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-control-center: point to gnome-session's libexecdir properly
Date: Sat, 16 Feb 2019 07:07:17 +0000
Message-ID: <55877.c464302611@nixpkgs.nixlore.dev>
In-Reply-To: <55877@nixpkgs.nixlore.dev>
References: <55877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55877#issuecomment-464302611
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems this option is used for the info panel, and obviously [the default when unset](https://gitlab.gnome.org/GNOME/gnome-control-center/blob/1fed01f2cd95fbf21c4390fe5ea9326e217c0f96/meson.build#L231) won't go very well.

> Noticed while investigating some ultimately unrelated problem,
but seems like whatever it wants gnome-session libexecdir for
looking for it **in a place that surely will not have those bits**
is likely not the best.

Think that's what you meant @dtzWill?
