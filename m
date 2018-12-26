From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] gawkextlib: init at unstable
Date: Wed, 26 Dec 2018 23:11:18 +0000
Message-ID: <51721.rc244059625@nixpkgs.nixlore.dev>
In-Reply-To: <51721.patch.5977631bae5d@nixpkgs.nixlore.dev>
References: <51721@nixpkgs.nixlore.dev> <51721.patch.5977631bae5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51721#discussion_r244059625
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/gawk/gawkextlib.nix b/pkgs/tools/text/gawk/gawkextlib.nix
> @@ -0,0 +1,80 @@
> [...]
> +
> +  nativeBuildInputs = [ autoconf automake autoreconfHook pkgconfig texinfo gettext
> +    rapidjson gd shapelib libharu lmdb gmp mpfr postgresql hiredis expat
> +  ];
> +
> +  buildInputs = [ gawk ];
> +
> +  configurePhase = "";

```suggestion
  dontConfigure = true;
```
