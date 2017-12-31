From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GDK_PIXBUF_MODULE_FILE should not be set in DE modules (KDE, Xfce)
Date: Sun, 31 Dec 2017 13:07:03 +0000
Message-ID: <33231.c354602870@nixpkgs.nixlore.dev>
In-Reply-To: <33231@nixpkgs.nixlore.dev>
References: <33231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33231#issuecomment-354602870
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMHO, these things should be done in the derivation (for an example, see nautilus), possibly in some more automated way.

This is done by `wrapGAppsHook`. The problem is, KDE needs GTK applications to support SVG icons, which requires a different module file than the wrapper uses. It looks like Xfce needs the same thing.

The correct solution is for KDE and Xfce to make the setting in their respective startup scripts.
