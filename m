From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcsx2: GS plugin failed to open
Date: Mon, 18 Jun 2018 10:55:53 +0000
Message-ID: <40834.c398017035@nixpkgs.nixlore.dev>
In-Reply-To: <40834@nixpkgs.nixlore.dev>
References: <40834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40834#issuecomment-398017035
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@va1entin 

Have you changed the login path to a non changing path as I suggested above? This should make the debug window go away.

The UI problems as well as all log errors in you first post `…GDK_IS_PIXBUF…` are all non PCSX2/NixOS related. They occur because you have not setup your GTK2 theme & engines. I assume that you use KDE. It might have setup GTK3 themes for you, but not or only partially GTK2. There are many examples online how to do this. KDE might help with this too. Usually you have to install a GTK2 theming engine (through nix) and a GTK2 theme that makes use of the installed engine. Further make sure that hicolor_icon_theme is installed, this might explain the missing icons.

GTK2 is really dated now, it isn't that well supported by WMs any more and has many issues like being unable to work correctly with HIDPI screens. I always struggle with these applications as well…
