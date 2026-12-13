From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dedalus: init at 3.0.5
Date: Sun, 13 Dec 2026 21:58:18 +0000
Message-ID: <600199.rc4906456395@nixpkgs.nixlore.dev>
In-Reply-To: <600199.patch.3c8843d6c0e7@nixpkgs.nixlore.dev>
References: <600199@nixpkgs.nixlore.dev> <600199.patch.3c8843d6c0e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600199#discussion_r4906456395
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213215818.RL4fbCR-cmnkQKoo9neRIFl2mnrSFDwP-WH6no9ci4E@z>

> diff --git a/pkgs/development/python-modules/dedalus/default.nix b/pkgs/development/python-modules/dedalus/default.nix
> @@ -0,0 +1,117 @@
> [...]
> +
> +  meta = {
> +    description = "A flexible framework for solving PDEs with modern spectral methods";
> +    longDescription = "Dedalus is a flexible framework for solving partial differential equations using modern spectral methods. The code is open-source and developed by a team of researchers studying astrophysical, geophysical, and biological fluid dynamics.";
> +    homepage = "https://dedalus-project.github.io/";
> +    changelog = "https://github.com/DedalusProject/dedalus/releases/tag/v${finalAttrs.version}";
> +    downloadPage = "https://github.com/DedalusProject/dedalus";
> +    license = lib.licenses.gpl3;

```suggestion
    license = lib.licenses.gpl3Only;
```

Just `gpl3` is deprecated. It should be either `gpl3Plus` or `gpl3Only` (in accordance with SPDX). I _think_ upstream intends to use `gpl3Only` looking at `dedalus/__init__.py`.
