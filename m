From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wrapGAppsHook: use it for some more packages
Date: Wed, 06 Dec 2017 13:36:15 +0000
Message-ID: <32210.c349641455@nixpkgs.nixlore.dev>
In-Reply-To: <32210@nixpkgs.nixlore.dev>
References: <32210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32210#issuecomment-349641455
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But you said before that programs using `wrapProgram --prefix XDG_DATA_DIRS $GSETTINGS_SCHEMAS_PATH`

Yes, the `wrapGAppsHook` will add everything necessary – but it will also add, for example, everything in build inputs that contains a `share` directory, even the things that are not needed.

> * program with or without GSETTINGS_SCHEMAS_PATH and without wrapGAppsHook that launched via menu doesn't inherit settings, though it inherits settings when launched from terminal

`GSETTINGS_SCHEMAS_PATH` does not really do anything. It is only a helper variable created by `glib` to be picked up by a `wrapProgram` invocation or `wrapGAppsHook`.

> Where? Dconf is not required, but gsettings_desktop_schemas is required for one particular case.

dconf library is a propagated dependency of `wrapGAppsHook`. We would like to remove it in favour of an impure solution (#11239) but it will require some work.
