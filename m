From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blugon: init at 1.11.4
Date: Sat, 16 Nov 2019 10:58:55 +0000
Message-ID: <73476.rc347086904@nixpkgs.nixlore.dev>
In-Reply-To: <73476.patch.08d2820fcc4b@nixpkgs.nixlore.dev>
References: <73476@nixpkgs.nixlore.dev> <73476.patch.08d2820fcc4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73476#discussion_r347086904
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blugon/default.nix b/pkgs/applications/misc/blugon/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "jumper149";
> +    repo = "blugon";
> +    rev = "c53b47eac7f9b23adeb62f8df10f38ffbc0dd156";
> +    sha256 = "0x320w2h5nlcgha4345i8ns15akb4kmrdgkh710s4r1n1by4x11r";
> +  };
> +
> +  buildInputs = [ python3 libX11 libXrandr gcc bash ];

```suggestion
  buildInputs = [ python3 libX11 libXrandr ];
```
and remove it in line 1 too.
Those are already included in stdenv :)
