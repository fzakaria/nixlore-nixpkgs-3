From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Flatpak
Date: Wed, 03 Jan 2018 11:46:23 +0000
Message-ID: <33371.c354993753@nixpkgs.nixlore.dev>
In-Reply-To: <33371@nixpkgs.nixlore.dev>
References: <33371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33371#issuecomment-354993753
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird, if I run `/nix/store/f8algjxyc5dal7jls16rnax7c5ibbhqx-flatpak-0.10.2.1/libexec/xdg-document-portal` manually, it works. For some reason the service does not start automatically.

There is also another message from `org.gnome.Photos`:

```
Tracker-Message: Could not get mtime for 'file:///home/jtojnar/.var/app/org.gnome.Photos/cache/tracker/meta.db': Error when getting information for file “/home/jtojnar/.var/app/org.gnome.Photos/cache/tracker/meta.db”: No such file or directory

(gnome-photos:2): Tracker-WARNING **: Falling back to bus backend, the direct backend failed to initialize: Could not open sqlite3 database:'/home/jtojnar/.var/app/org.gnome.Photos/cache/tracker/meta.db': unable to open database file
```

Edit: Upstream bug: https://gitlab.gnome.org/GNOME/gnome-photos/issues/51
