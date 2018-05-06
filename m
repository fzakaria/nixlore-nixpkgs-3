From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: WINEARCH set to win64 but '/tmp/prefix' is a 32-bit installation
Date: Sun, 06 May 2018 10:32:59 +0000
Message-ID: <40023.c386869558@nixpkgs.nixlore.dev>
In-Reply-To: <40023@nixpkgs.nixlore.dev>
References: <40023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40023#issuecomment-386869558
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the default as of now is a 32bit install of wine. https://github.com/NixOS/nixpkgs/blob/90cfaf1ab343eeb5dfa80bf56dfc6e66f88e613e/pkgs/misc/emulators/wine/default.nix#L11 is misleading, as it shows a default of `build = winewow` for 64bit systems. but this gets overwritten by default in https://github.com/NixOS/nixpkgs/blob/90cfaf1ab343eeb5dfa80bf56dfc6e66f88e613e/pkgs/top-level/all-packages.nix#L20845

so just set `config.wine.build = "wineWow"` and then rebuild. hope this helps.
