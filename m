From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thinkpad-scripts: init at 4.12.0
Date: Tue, 25 Feb 2020 08:25:13 +0000
Message-ID: <81007.rc383720874@nixpkgs.nixlore.dev>
In-Reply-To: <81007.patch.9ab5fbfb9650@nixpkgs.nixlore.dev>
References: <81007@nixpkgs.nixlore.dev> <81007.patch.9ab5fbfb9650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81007#discussion_r383720874
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/thinkpad-scripts/default.nix b/pkgs/tools/misc/thinkpad-scripts/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  makeFlags = [
> +    "DESTDIR=$(out)"
> +    "SPHINXBUILD=${python3Packages.sphinx}/bin/sphinx-build"
> +    "SHELL=${bash}/bin/bash"
> +  ];
> +
> +  buildInputs = with python3Packages; [ sphinx ];

```suggestion
  nativeBuildInputs = with python3Packages; [ sphinx ];
```
