From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wrapGAppsHook: use it for some more packages
Date: Thu, 07 Dec 2017 08:54:06 +0000
Message-ID: <32210.c349903079@nixpkgs.nixlore.dev>
In-Reply-To: <32210@nixpkgs.nixlore.dev>
References: <32210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32210#issuecomment-349903079
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar 
> GSETTINGS_SCHEMAS_PATH ... to be picked up by a wrapProgram

Meant exactly that (wrapProgram --prefix XDG_DATA_DIRS $GSETTINGS_SCHEMAS_PATH).

> dconf library is a propagated dependency of wrapGAppsHook. We would like to remove it in favour of an impure solution (#11239) but it will require some work.

Oops, indeed. Termite shell messed tests on my side. Its a gtk program wrapped with wrapGAppsHook and it propagates wrapper context to the childs. Dconf library is indeed needed as well as gsettings_desktop_schemas to make programs use dconf settings.

> Yes, the wrapGAppsHook will add everything necessary – but it will also add, for example, everything in build inputs that contains a share directory, even the things that are not needed.

So did we go a right route or there is a better way without possibility to break anything? I don't know one except a module with setting like `...useDconf = true;` which will just add dconf library's gio/modules to GIO_EXTRA_MODULES and gsettings-desktop-schemas to XDG_DATA_DIRS environment variables.
