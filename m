From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deluge: 1.1.11 -> 2.0.3
Date: Mon, 28 Oct 2019 22:42:47 +0000
Message-ID: <64542.c547177423@nixpkgs.nixlore.dev>
In-Reply-To: <64542@nixpkgs.nixlore.dev>
References: <64542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64542#issuecomment-547177423
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I just found it and needed to test (the thin client part of) it. So the GTK client works, but it is missing icons everywhere.

This is what happens at startup:
```
(deluge:22236): Gtk-WARNING **: 23:38:11.963: Could not find the icon 'list-remove-symbolic-ltr'. The 'hicolor' theme
was not found either, perhaps you need to install it.
You can get a copy from:
	http://icon-theme.freedesktop.org/releases
```

I then added hicolor-icon-theme to propagated build inputs, that got rid of the error message, but icons are still missing, primarily the ones on the toolbar.
