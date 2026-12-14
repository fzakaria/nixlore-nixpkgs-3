From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exegol4: fix invalid gitpython version
Date: Mon, 14 Dec 2026 21:59:54 +0000
Message-ID: <602507.rc4920882897@nixpkgs.nixlore.dev>
In-Reply-To: <602507.patch.d7528e41cf56@nixpkgs.nixlore.dev>
References: <602507@nixpkgs.nixlore.dev> <602507.patch.d7528e41cf56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602507#discussion_r4920882897
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214215954.xKKBTrhsXbuwvAbSU277RF-yIXWzhZRIKahCJRnEyPI@z>

> diff --git a/pkgs/by-name/ex/exegol4/package.nix b/pkgs/by-name/ex/exegol4/package.nix
> @@ -14,6 +14,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
>      hash = "sha256-+LnZSFRW7EvG+cPwMStgO6qD4AjOGkLzCarXBrW3Aak=";
>    };
>  
> +  postPatch = ''
> +    sed -i 's/GitPython~=3.1.43/GitPython>=3.1.43/' pyproject.toml
> +  '';

Why not as `pythonRelaxDeps`?
