From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dedalus: init at 3.0.5
Date: Sun, 13 Dec 2026 21:55:02 +0000
Message-ID: <600199.rc4906443621@nixpkgs.nixlore.dev>
In-Reply-To: <600199.patch.dbbb3589e861@nixpkgs.nixlore.dev>
References: <600199@nixpkgs.nixlore.dev> <600199.patch.dbbb3589e861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600199#discussion_r4906443621
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213215502.67jzkE-qEv8HuKdGzZgg4lZkvoNUow0x5Jvf8c0s9TQ@z>

> diff --git a/pkgs/development/python-modules/dedalus/default.nix b/pkgs/development/python-modules/dedalus/default.nix
> @@ -0,0 +1,117 @@
> [...]
> +
> +  pythonImportsCheck = [ "dedalus" ];
> +
> +  meta = {
> +    description = "A flexible framework for solving PDEs with modern spectral methods";
> +    longDescription = "Dedalus is a flexible framework for solving partial differential equations using modern spectral methods. The code is open-source and developed by a team of researchers studying astrophysical, geophysical, and biological fluid dynamics.";
> +    homepage = "https://dedalus-project.github.io/";
> +    changelog = "https://github.com/DedalusProject/dedalus/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/DedalusProject/dedalus/releases/tag/v${finalAttrs.src.tag}";
```

`src.tag` is usually preferred here because the URL expects a tag after `/tag/`.
