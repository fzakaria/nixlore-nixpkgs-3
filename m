From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdfonts: reuse individual fonts
Date: Sat, 02 May 2020 09:05:49 +0000
Message-ID: <86459.rc418934221@nixpkgs.nixlore.dev>
In-Reply-To: <86459.patch.5c158af459f8@nixpkgs.nixlore.dev>
References: <86459@nixpkgs.nixlore.dev> <86459.patch.5c158af459f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86459#discussion_r418934221
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/nerdfonts/default.nix b/pkgs/data/fonts/nerdfonts/default.nix
> @@ -25,33 +26,97 @@ let
> [...]
> +  # This package is just a thin symlink join which wraps the separate font
> +  # packages under the same store path.
> +  name = "nerdfonts-${version}";
> +  paths = lib.attrValues fontPkgs;
> +  # Make each font available also as attributes of nerdfonts package. That is,
> +  # individual font packages can be accessed as nerdfonts._3270,
> +  # nerdfonts.agave, nerdfonts.anonymous-pro and so on.
> +  passthru = fontPkgs;

Interesting.... This doesn't really work if you try e.g:

```
nix-build -A nerdfonts.agave
```

And you haven't built `nerdfonts` with "Agave" ever..

I'm afraid this also explains the issue of these fonts not found in `nix search -u nerdfonts`.
