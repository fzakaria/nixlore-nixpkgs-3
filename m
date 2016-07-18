From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtcreator unusable
Date: Mon, 18 Jul 2016 18:36:34 +0000
Message-ID: <17057.c233418170@nixpkgs.nixlore.dev>
In-Reply-To: <17057@nixpkgs.nixlore.dev>
References: <17057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17057#issuecomment-233418170
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the "No valid kits found" error is by design. The qtcreator package doesn't bundle a Qt toolkit, you have to install that yourself.

Regardless of whether it's a feature on most distros, nothing I try (install qt5Full in the profile, launch from inside a Qt package's nix-shell) can get me past it. It's trying and failing to find something that NixOS needs to be able to point it at. Obviously Qt itself is available or it wouldn't be able to launch. It can even open and manipulate .ui files manually, just not projects.

> Compared with release-16.03, running qtcreator on master gives these warnings:

I think this is only a problem if you're running Gnome, or have otherwise somehow gotten qt5 to use the GTK style. Still a bug, certainly, but it doesn't reproduce in the no-DE case.
