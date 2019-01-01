From: "bug-buster-yom" <bug-buster-yom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some packages do not use absolute gapplication path in desktop files
Date: Tue, 01 Jan 2019 21:09:45 +0000
Message-ID: <53111.c450757079@nixpkgs.nixlore.dev>
In-Reply-To: <53111@nixpkgs.nixlore.dev>
References: <53111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53111#issuecomment-450757079
X-GitHub-Login: bug-buster-yom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some news. I did the test you requested.

> Do you mean that if you cp /run/current-system/sw/share/applications/org.gnome.Weather.Application.desktop ~/.local/share/applications and restart GNOME Shell, it will not appear in the menu

Yes, absolutely.

> but after you change the Icon to an existing absolute path it will appear?

No (to my surprise). When I worked around the bug, I made a quite minimalist desktop file from scratch. So I tried other changes.

In the copied desktop file, there is:

~~~
Exec=gapplication launch org.gnome.Weather.Application
~~~

When I replace it with `Exec=gnome-weather`, I suddenly have the icon showing (without needing to restart). This way, I get the Gnome Weather icon without having to change the `Icon` entry (but I can have another icon with a path to its file).

In the (working from start) Gnome Photos desktop file, there is `Exec=gnome-photos`.

---

~~~
bash -c 'IFS=:; for d in $XDG_DATA_DIRS; do find "$d" -name org.gnome.Weather.png; done'
~~~

Icons are found, various sizes (PNG files).
