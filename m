From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add Emacs packages: apheleia, isearch-prop, isearch-plus
Date: Sun, 06 Jun 2021 02:25:34 +0000
Message-ID: <81061.rc646061784@nixpkgs.nixlore.dev>
In-Reply-To: <81061.patch.0d44260ebc4f@nixpkgs.nixlore.dev>
References: <81061@nixpkgs.nixlore.dev> <81061.patch.0d44260ebc4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81061#discussion_r646061784
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/youtube-dl/default.nix b/pkgs/applications/editors/emacs/elisp-packages/youtube-dl/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  buildPhase = ''
> +    emacs -L . --batch -f batch-byte-compile *.el
> +  '';
> +
> +  installPhase = ''
> +    install -d $out/share/emacs/site-lisp
> +    install *.el *.elc $out/share/emacs/site-lisp
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    install -d $out/share/emacs/site-lisp
    install *.el *.elc $out/share/emacs/site-lisp
    runHook postInstall
  '';
```

And the same on the other files.
