From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xournalpp / xournal++ crashes at startup
Date: Mon, 10 Feb 2020 06:16:06 +0000
Message-ID: <63715.c583972476@nixpkgs.nixlore.dev>
In-Reply-To: <63715@nixpkgs.nixlore.dev>
References: <63715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63715#issuecomment-583972476
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd be happy to take a fix to xournalpp here, but I'm not quite sure what the best approach is. My understanding is that GTK+ itself is what's crashing if the "image-missing" icon isn't found - see [here](https://github.com/GNOME/gtk/blob/cc22987b1bcbc9aee2c591705d61a064e3de6a81/gtk/gtkiconhelper.c#L113-L118).

As I understand it, we have the following options:
* Unconditionally wrap `xournalpp` with some icon theme; I'm not sure how this interacts with allowing users to still customize things themselves.
* Fix GTK+ to not crash if the icon is missing; I don't know how to do this
* Try to detect this case in `xournalpp` or other utilities and throw an error; I could probably write a wrapper that searched `XDG_ICON_DIRS`, but I'm not 100% sure this works, and it feels too hacky.
* Maybe create an "empty" icon theme that's always linked by default and contains only the `image-missing.png` image?
