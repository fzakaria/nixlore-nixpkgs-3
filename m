From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging for Gnome Games (libretro frontend)
Date: Sun, 23 May 2021 19:00:38 +0000
Message-ID: <68863.c846609052@nixpkgs.nixlore.dev>
In-Reply-To: <68863@nixpkgs.nixlore.dev>
References: <68863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68863#issuecomment-846609052
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/cc @NixOS/gnome My [branch](https://github.com/DamienCassou/nixpkgs/tree/gnome-games) has a buildable Gnome Games package. Because Gnome Games still [depend on Tracker 2](https://gitlab.gnome.org/GNOME/gnome-games/-/merge_requests/424) and Gnome ships with Tracker 3, I had to include a derivation for tracker 2. When launching gnome-games, I get an error:

```
(org.gnome.Games:224080): GLib-GIO-ERROR **: 20:59:12.294: Settings schema 'org.freedesktop.Tracker.FTS' is not installed
Trace/breakpoint trap (core dumped)
```

I'm not on NixOS and I don't have tracker running so I'm not sure what the next step is.
