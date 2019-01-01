From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some packages do not use absolute gapplication path in desktop files
Date: Tue, 01 Jan 2019 18:18:53 +0000
Message-ID: <53111.c450747818@nixpkgs.nixlore.dev>
In-Reply-To: <53111@nixpkgs.nixlore.dev>
References: <53111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53111#issuecomment-450747818
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not certain if the whole application entry was missing in the menu, or just that a question mark was displayed above the name instead of the proper icon. Could you clarify which one is the case?

> Well, Gnome Maps and Gnome Weather seem to be installed by default with Gnome. I guess `services.xserver.desktopManager.gnome3.enable = true;` in `configuration.nix` is enough to have it installed.

Yep, that should be enough if you do not exclude them using `environment.gnome3.excludePackages`.

>     * `nix-env -i gnome-weather`

I was only trying to determine if you installed the apps using `nix-env` or through `configuration.nix`. Either one should be enough.

> (Notice: it's `Maps.desktop` and not `Maps.Application.desktop`)

The name does not really matter; the `.Application` suffix is just something the Weather authors decided to do for some reason.

> For the desktop file of Gnome Photos, which is an application showing a proper icon in the menu, I have multiple `Icon` entries, with localizations. E.g. `Icon[fr]=org.gnome.Photos`.

The non-localized `Icon` key is used as fallback so that should not be the case.
