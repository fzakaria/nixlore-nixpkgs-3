From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome3.gnome-boxes: add glib-networking
Date: Wed, 06 Nov 2019 01:06:11 +0000
Message-ID: <72853.c550094175@nixpkgs.nixlore.dev>
In-Reply-To: <72853@nixpkgs.nixlore.dev>
References: <72853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72853#issuecomment-550094175
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill The issue is the gio module, wrapGAppsHook will add it to `GIO_EXTRA_MODULES`.
Users who run into this aren't using the `glib-networking` module which sets this globally. We have this in the module because not every application is wrapped properly.

Though we'd like to remove that eventually, I think, so the proper solution is to bloat the closure of the app with `glib-networking`.
