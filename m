From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cadical: init at 1.2.1
Date: Sun, 29 Mar 2020 09:53:37 +0000
Message-ID: <83224.rc399773383@nixpkgs.nixlore.dev>
In-Reply-To: <83224.patch.c5a12e33d29e@nixpkgs.nixlore.dev>
References: <83224@nixpkgs.nixlore.dev> <83224.patch.c5a12e33d29e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83224#discussion_r399773383
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/cadical/default.nix b/pkgs/applications/science/logic/cadical/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    repo = pname;
> +    rev = "92d72896c49b30ad2d50c8e1061ca0681cd23e60";
> +    hash = "sha256:1a66xkw42ad330fvw8i0sawrmg913m8wrq5c85lw5qandkwvxdi6";
> +  };
> +
> +  configurePhase = "./configure";
> +  # nativeBuildInputs = [ make ];
> +  buildInputs = [ ];

```suggestion
  dontAddPrefix = true;
```
It seems this was necessary because the configure script does not support `--prefix`. It's helpful for review and future maintenance to have information like this in comments. Anyways, the generic configure phase does cover this special case (see [here](https://github.com/NixOS/nixpkgs/blob/ec9cf578e56ff7c3045878f86506338b0112777d/pkgs/stdenv/generic/setup.sh#L970)), so we can just use that :+1:
