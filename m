From: "bug-buster-yom" <bug-buster-yom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some packages do not use absolute gapplication path in desktop files
Date: Tue, 01 Jan 2019 17:37:20 +0000
Message-ID: <53111.c450745482@nixpkgs.nixlore.dev>
In-Reply-To: <53111@nixpkgs.nixlore.dev>
References: <53111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53111#issuecomment-450745482
X-GitHub-Login: bug-buster-yom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, Gnome Maps and Gnome Weather seem to be installed by default with Gnome. I guess `services.xserver.desktopManager.gnome3.enable = true;` in `configuration.nix` is enough to have it installed.

But, to further investigate, I did execute the commands you suggested:

- `nix-env -i gnome-weather`
- `bash -c 'IFS=:; for d in $XDG_DATA_DIRS; do find "$d" -name org.gnome.Weather.Application.desktop; done'`

Result:

~~~
/home/user/.nix-profile/share/applications/org.gnome.Weather.Application.desktop
/run/current-system/sw/share/applications/org.gnome.Weather.Application.desktop
~~~

So, there actually is a `.desktop` file, for Weather. For Maps, there is also a `.desktop` file:

~~~
/home/user/.nix-profile/share/applications/org.gnome.Maps.desktop
/run/current-system/sw/share/applications/org.gnome.Maps.desktop
~~~

(Notice: it's `Maps.desktop` and not `Maps.Application.desktop`)

On another computer, still in 18.03, with Gnome installed (`services.xserver.desktopManager.gnome3.enable = true;`) and not having run `nix-env`, I only have:

~~~
/run/current-system/sw/share/applications/org.gnome.Weather.Application.desktop
~~~

I'm not (yet) super proficient with Nix, but I understand that there is a system wide file installed from `configuration.nix` and a user specific one installed with `nix-env`. Seems good.

For Weather, in both 18.03 system wide desktop file and 18.09 user specific desktop file, we have:

`Icon=org.gnome.Weather`

For the desktop file of Gnome Photos, which is an application showing a proper icon in the menu, I have multiple `Icon` entries, with localizations. E.g. `Icon[fr]=org.gnome.Photos`.

The cause could be either the missing localization of icons in the desktop file; or a failure to link `org.gnome.Weather` with any actual icon file path.
