From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snippetpixie: init at 1.2.2
Date: Wed, 11 Dec 2019 23:12:11 +0000
Message-ID: <75472.c564775172@nixpkgs.nixlore.dev>
In-Reply-To: <75472@nixpkgs.nixlore.dev>
References: <75472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75472#issuecomment-564775172
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested it installed and the
```
** (com.github.bytepixie.snippetpixie:4421): WARNING **: 18:08:44.607: Application.vala:821: Could not find desktop file with name: com.github.bytepixie.snippetpixie.desktop
```

error goes away. Though for the reason at
> 

> This is weird because [`DesktopAppInfo`](https://github.com/bytepixie/snippetpixie/blob/c5a2839252dd76d626a7392e706f79b9b0a8a2ea/src/Application.vala#L818) should work because the docs state
> 
> > https://valadoc.org/gio-unix-2.0/GLib.DesktopAppInfo.DesktopAppInfo.html
> > GIO is looking for a desktop file with this name in the `applications` subdirectories of the XDG data directories (i.e. the directories specified in the `XDG_DATA_HOME` and `XDG_DATA_DIRS` environment variables).
> 
> and to support running applications uninstalled, for purity, our wrapper scripts set
> 
> ```
> export XDG_DATA_DIRS='/nix/store/fyajylfficz2kd1lnbbrg
> ```

the child process (the actual program) will inherit adding the `share` dir of the package to XDG_DATA_DIRS via the wrapGAppsHook script. Meaning, for reasons documented in glib, this shouldn't be an issue.
