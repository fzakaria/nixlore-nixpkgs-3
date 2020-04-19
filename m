From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildGoPackage: use $out instead of $bin
Date: Sun, 19 Apr 2020 17:01:10 +0000
Message-ID: <85535.rc410946737@nixpkgs.nixlore.dev>
In-Reply-To: <85535.patch.3f175184904d@nixpkgs.nixlore.dev>
References: <85535@nixpkgs.nixlore.dev> <85535.patch.3f175184904d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85535#discussion_r410946737
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-packages/generic/default.nix b/pkgs/development/go-packages/generic/default.nix
> @@ -245,7 +245,7 @@ let
>      } // meta // {
>        # add an extra maintainer to every package
>        maintainers = (meta.maintainers or []) ++
> -                    [ lib.maintainers.lethalman ];
> +                    [ ];

Just drop the whole `// { maintainers = ...; }`.
