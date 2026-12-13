From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dedalus: init at 3.0.5
Date: Sun, 13 Dec 2026 21:50:45 +0000
Message-ID: <600199.rc4906418914@nixpkgs.nixlore.dev>
In-Reply-To: <600199.patch.3c8843d6c0e7@nixpkgs.nixlore.dev>
References: <600199@nixpkgs.nixlore.dev> <600199.patch.3c8843d6c0e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600199#discussion_r4906418914
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213215045.fF9XKU6l41qRjqZrSm6_E-gCAc_THrdfZoERflxmOlY@z>

> diff --git a/pkgs/development/python-modules/dedalus/default.nix b/pkgs/development/python-modules/dedalus/default.nix
> @@ -0,0 +1,117 @@
> [...]
> +    python -m dedalus test
> +    runHook postCheck
> +  '';
> +
> +  pythonImportsCheck = [ "dedalus" ];
> +
> +  meta = {
> +    description = "A flexible framework for solving PDEs with modern spectral methods";

```suggestion
    description = "Flexible framework for solving PDEs with modern spectral methods";
```

nixpkgs is a little picky about the contents of `meta.description`: https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
