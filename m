From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ida-pro: 9.2.250908 -> 9.5.261026
Date: Sat, 26 Dec 2026 08:39:10 +0000
Message-ID: <599610.rc5059670908@nixpkgs.nixlore.dev>
In-Reply-To: <599610.patch.0046769201b4@nixpkgs.nixlore.dev>
References: <599610@nixpkgs.nixlore.dev> <599610.patch.0046769201b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599610#discussion_r5059670908
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226083910.gSG3nFrKKtt7fTOnqb99af6ucNdz1Rdrrt6Wc-gJJeM@z>

> diff --git a/pkgs/by-name/id/ida-pro/linux.nix b/pkgs/by-name/id/ida-pro/linux.nix
> @@ -0,0 +1,187 @@
> [...]
> +    addAutoPatchelfSearchPath $IDADIR
> +
> +    # Link the binaries to the output.
> +    # Also, hack the PATH so that pythonForIDA is used over the system python.
> +    for bb in ida; do
> +      wrapProgram $IDADIR/$bb \
> +        --set IDADIR $IDADIR \
> +        --prefix QT_PLUGIN_PATH : $IDADIR/plugins/platforms \

```suggestion
        --prefix QT_PLUGIN_PATH : $IDADIR/plugins \
```
