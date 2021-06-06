From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add Emacs packages: apheleia, isearch-prop, isearch-plus
Date: Sun, 06 Jun 2021 02:26:18 +0000
Message-ID: <81061.rc646061899@nixpkgs.nixlore.dev>
In-Reply-To: <81061.patch.0d44260ebc4f@nixpkgs.nixlore.dev>
References: <81061@nixpkgs.nixlore.dev> <81061.patch.0d44260ebc4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81061#discussion_r646061899
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/youtube-dl/default.nix b/pkgs/applications/editors/emacs/elisp-packages/youtube-dl/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    sha256 = "sha256-Etl95rcoRACDPjcTPQqYK2L+w8OZbOrTrRT0JadMdH4=";
> +  };
> +
> +  buildInputs = [ emacs ];
> +
> +  buildPhase = ''
> +    emacs -L . --batch -f batch-byte-compile *.el
> +  '';

```suggestion
  buildPhase = ''
    runHook preBuild
    emacs -L . --batch -f batch-byte-compile *.el
    runHook postBuild
  '';
```

And the same on the other files.
