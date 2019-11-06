From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chromium: replace update.nix with Python impl
Date: Wed, 06 Nov 2019 21:07:23 +0000
Message-ID: <72932.rc343327633@nixpkgs.nixlore.dev>
In-Reply-To: <72932.patch.de69b705d2af@nixpkgs.nixlore.dev>
References: <72932@nixpkgs.nixlore.dev> <72932.patch.de69b705d2af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72932#discussion_r343327633
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/update.py b/pkgs/applications/networking/browsers/chromium/update.py
> @@ -0,0 +1,51 @@
> [...]
> +    # A good future enhancement would be to fetch both sources and
> +    # binaries at the same.  The tasks aren't dependent on each other
> +    # -- it's just more annoying to assemble the final channels
> +    # dictionary that way.
> +    channels = dict(pool.starmap(prefetch_source, channels.items()))
> +    channels = dict(pool.starmap(prefetch_bin, channels.items()))
> +
> +argv = ['nix-instantiate', '--eval', '--json', '-A', 'chromium.meta.position']

This will fail if the script is run from any other directory other than the repository root, so I'd instead use something like this:

```python
os.path.dirname(os.path.abspath(__file__))
```

... which I think is also easier to see what this is supposed to do.
