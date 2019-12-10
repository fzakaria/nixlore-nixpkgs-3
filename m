From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/slim: reintroduce
Date: Tue, 10 Dec 2019 03:38:05 +0000
Message-ID: <75389.c563700457@nixpkgs.nixlore.dev>
In-Reply-To: <75389@nixpkgs.nixlore.dev>
References: <75389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75389#issuecomment-563700457
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj

> Mybe mention instead that `slim` is now your `slim-ng`

What for? It is a drop-in replacement.

@jtojnar

> * It is missing the ability to load session files from `$XDG_DATA_DIRS`, or some other way of loading desktop files from more than a single `sessiondir`. While we are currently linking upstream session files into a single tree, `$out/share/xsessions` and `$out/share/wayland-sessions` will always be different directories (session type is determined from the directory name).

This would very easy to implement, assuming this is ever required. But since Wayland support is unlikely (because pretty much everything will need to be rewritten) I don't really see a problem.

> * Wayland sessions are not supported.

Yes. Wayland support is unlikely. Unless there exists a small library that would allow to reimplement the rendering code for both X11 and Wayland in a single breath.

(Hm. Sounds like SDL. Rewriting it for SDL sounds doable and maybe even enjoyable, so maybe. Not soon, thought, I have other plans for quite awhile.)

> * Desktop environments are moving towards using [systemd for starting sessions](https://blogs.gnome.org/laney/2018/06/26/starting-sessions-with-systemd/), and without upstream, adding support would fall on us.

Looks fairly easy to implement, thought I don't particularly like the idea. IMHO, if you want to run stuff with systemd-user you can just plug it into a *.desktop file or whatever. Why should DM even care about it? Sound like another not-invented-here-so-systemd-will-have-reinvent-this-one-too thing to me.

> It is misleading when a software with limited and frozen feature set is advertised as an alternative to modern maintained DMs. In order for SLIM to get back to tree, it should be de-emphasized in the documentation, and users should be warned about its state of development and supported features.

Sure. Will fix.
