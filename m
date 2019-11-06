From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chromium: replace update.nix with Python impl
Date: Wed, 06 Nov 2019 21:01:41 +0000
Message-ID: <72932.rc343325196@nixpkgs.nixlore.dev>
In-Reply-To: <72932.patch.de69b705d2af@nixpkgs.nixlore.dev>
References: <72932@nixpkgs.nixlore.dev> <72932.patch.de69b705d2af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72932#discussion_r343325196
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/update.py b/pkgs/applications/networking/browsers/chromium/update.py
> @@ -0,0 +1,51 @@
> [...]
> +        channels[version['channel']] = {'version': version['current_version']}
> +
> +with Pool(5) as pool:
> +    # A good future enhancement would be to fetch both sources and
> +    # binaries at the same.  The tasks aren't dependent on each other
> +    # -- it's just more annoying to assemble the final channels
> +    # dictionary that way.
> +    channels = dict(pool.starmap(prefetch_source, channels.items()))

Given that `upstream-info.json` is not checked before, this will *always* download all the tarballs even though no update is needed, so I'd suggest reading `upstream-info.json` and only download tarballs if there is a new version available.
