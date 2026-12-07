From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] theme-forge-stellar-burst, theme-forge-stellar-loom, theme-forge-solar-sail, theme-forge-nebular-fusion: init
Date: Mon, 07 Dec 2026 10:04:50 +0000
Message-ID: <564975.rc4823658791@nixpkgs.nixlore.dev>
In-Reply-To: <564975.patch.3471614e8b9e@nixpkgs.nixlore.dev>
References: <564975@nixpkgs.nixlore.dev> <564975.patch.3471614e8b9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564975#discussion_r4823658791
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207100450.zxaEG5YCGCEMyKun4LwIzYdlwMeWejadmaVUxNoO_uE@z>

> diff --git a/pkgs/by-name/th/theme-forge-nebular-fusion/package.nix b/pkgs/by-name/th/theme-forge-nebular-fusion/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +        __structuredAttrs = true;
> +        strictDeps = true;
> +        nativeBuildInputs = [ python3 ];
> +      }
> +      ''
> +        export HOME="$TMPDIR/home"
> +        mkdir -p "$HOME"
> +        python ${./smoke-test.py} ${finalAttrs.finalPackage} ${finalAttrs.src}

```suggestion
        ${lib.getExe python} ${./smoke-test.py} ${finalAttrs.finalPackage} ${finalAttrs.src}
```
