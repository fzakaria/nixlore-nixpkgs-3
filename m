From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Allow postgresql to cross compile
Date: Sun, 29 Jul 2018 15:25:27 +0000
Message-ID: <44083.rc205977978@nixpkgs.nixlore.dev>
In-Reply-To: <44083.patch.f539c300954a@nixpkgs.nixlore.dev>
References: <44083@nixpkgs.nixlore.dev> <44083.patch.f539c300954a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44083#discussion_r205977978
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
> @@ -22,14 +22,18 @@ let
> [...]
>        "--sysconfdir=/etc"
>        "--libdir=$(lib)/lib"
>      ]
> -      ++ lib.optional (stdenv.isDarwin)  "--with-uuid=e2fs"
> -      ++ lib.optional (!stdenv.isDarwin) "--with-ossp-uuid";
> +      ++ lib.optional stdenv.isDarwin  "--with-uuid=e2fs"
> +      ++ lib.optional (!stdenv.isDarwin) "--with-ossp-uuid"
> +      ++ lib.optional stdenv.isCross "--with-system-tzdata=${tzdata}";

This one you can probably do unconditionally.
