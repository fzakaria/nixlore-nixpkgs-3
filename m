From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ulauncher: 4.4.0.r1 -> 5.6.1
Date: Wed, 04 Mar 2020 20:57:46 +0000
Message-ID: <81207.c594835615@nixpkgs.nixlore.dev>
In-Reply-To: <81207@nixpkgs.nixlore.dev>
References: <81207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81207#issuecomment-594835615
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We can rely on this because it will be linked at /run/current-system/sw/share

Hmm. On my system, `tree /run/current-system/sw | grep -i ulauncher` returns no results after running `nix-build` on a local nixpkgs.

EDIT: ohhh, I think you meant to say it's only linked when the package is put in `environment.systemPackages`? 

> This wraps XDG_DATA_DIRS to always have the nix store path ${ulauncher.out}/share. So this is perfect to rely on.

Hmm, I guess I don't understand. Should I patch ulauncher so that it, instead of turning `XDG_DATA_DIRS` into an abs path on the first run, stores literally `$XDG_DATA_DIRS/ulauncher/media/google-search-icon.png` in `shortcuts.json` then make the path string absolute (in memory, not in the file) each time ulauncher is run?
