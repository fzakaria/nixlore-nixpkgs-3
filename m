From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scid-vs-pc: 4.18.1 -> 4.19
Date: Sat, 02 Feb 2019 02:05:15 +0000
Message-ID: <53800.rc253248733@nixpkgs.nixlore.dev>
In-Reply-To: <53800.patch.b7f7b5e8beea@nixpkgs.nixlore.dev>
References: <53800@nixpkgs.nixlore.dev> <53800.patch.b7f7b5e8beea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53800#discussion_r253248733
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/scid-vs-pc/default.nix b/pkgs/games/scid-vs-pc/default.nix
> @@ -1,15 +1,15 @@
> [...]
> -    url = "mirror://sourceforge/scidvspc/scid_vs_pc-4.18.1.tgz";
> -    sha256 = "01nd88g3wh3avz1yk9fka9zf20ij8dlnpwzz8gnx78i5b06cp459";
> +    url = "mirror://sourceforge/scidvspc/scid_vs_pc-${version}.tgz";
> +    sha256 = "1k2cgs6bjyrmxy5x6x1chmrxfmm224p3r9r9mpc37kridk4hshqs";
>    };
>  
> -  buildInputs = [ tcl tk libX11 zlib makeWrapper ];
> +  nativeBuildInputs = [ tcl tk libX11 zlib makeWrapper ];

`makeWrapper` indeed belongs to `nativeBuildInputs`, but this is not true for `libX11`, `tcl`, `tk`, `zlib` here.
