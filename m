From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: document how to install dictionaries
Date: Sun, 25 Oct 2026 01:10:01 +0000
Message-ID: <71278.c6391780319@nixpkgs.nixlore.dev>
In-Reply-To: <71278@nixpkgs.nixlore.dev>
References: <71278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71278#issuecomment-6391780319
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     * Firefox: [Install extensions manually or using Home Manager.](https://gitlab.com/engmark/root/-/blob/92f2abcaedd7b6a86aa235c4c686a9a4d0f2c931/modules/home-manager/firefox.nix#L15) Does not detect Aspell or Hunspell dictionaries installed system-wide. 😐

Firefox [supports](https://hg-edge.mozilla.org/mozilla-central/rev/b9cd3d1a34e0) the `DICPATH` environment variable. When dictionaries are installed system wide with `environment.systemPackages = [ pkgs.hunspellDicts.xx_XX ]`, `/run/current-system/sw/share/hunspell/` is populated with the specified dictionaries.

Running Firefox with `DICPATH=/run/current-system/sw/share/hunspell` then uses the system installed dictionaries.

We should probably consider adding this to the Firefox wrapper.
