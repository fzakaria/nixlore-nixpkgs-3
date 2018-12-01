From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add bisect_ppx and bisect_ppx-ocamlbuild
Date: Sat, 01 Dec 2018 01:50:25 +0000
Message-ID: <51276.rc238047035@nixpkgs.nixlore.dev>
In-Reply-To: <51276.patch.6ca50c3deb65@nixpkgs.nixlore.dev>
References: <51276@nixpkgs.nixlore.dev> <51276.patch.6ca50c3deb65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51276#discussion_r238047035
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/bisect_ppx-ocamlbuild/default.nix b/pkgs/development/ocaml-modules/bisect_ppx-ocamlbuild/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  name = "ocaml${ocaml.version}-bisect_ppx-ocamlbuild-${version}";
> +
> +  src = fetchFromGitHub {
> +    owner = "aantron";
> +    repo = "bisect_ppx";
> +    rev = version;
> +    sha256 = "1plhm4pvrhpapz5zaks194ji1fgzmp13y942g10pbn9m7kgkqg4h";
> +  };

```
inherit (bisect_ppx) src meta version;
```
