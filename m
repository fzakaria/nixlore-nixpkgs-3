From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wrapGAppsHook: use it for some more packages
Date: Thu, 07 Dec 2017 23:02:19 +0000
Message-ID: <32210.c350121334@nixpkgs.nixlore.dev>
In-Reply-To: <32210@nixpkgs.nixlore.dev>
References: <32210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32210#issuecomment-350121334
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So did we go a right route or there is a better way without possibility to break anything?

Making sure the resulting derivation does not contain unnecessary dependencies and splitting them would work for some (`gobjectIntrospection` https://github.com/NixOS/nixpkgs/issues/32293). Other, unfortunately, contain share directory that is only needed during make (`appstream-glib`) – for those, in order not to be included in the derivation, we would need to teach `wrapsGAppsHook` to distinguish between build-time and run-time dependencies. That could be accomplished either by adding a new attribute for explicitly listed the dependencies to add to the wrapper, or by excluding those in `nativeBuildInputs`.

> I don't know one except a module with setting like ...useDconf = true; which will just add dconf library's gio/modules to GIO_EXTRA_MODULES and gsettings-desktop-schemas to XDG_DATA_DIRS environment variables

The schemas might be useful even without dconf backend, for now I would keep them. 
`dconf.nix` module would append to `GIO_EXTRA_MODULES` as you describe, see example https://github.com/NixOS/nixpkgs/blob/6f64bc561777f205fffae1ae7c231a8bbacb27a0/nixos/modules/hardware/opengl.nix#L138-L139 and add `dconf` to `systemPackages`.
