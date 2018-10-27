From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Split pinentry flavours and enable udisks2 on install media again
Date: Sat, 27 Oct 2018 21:27:05 +0000
Message-ID: <49270.rc228727080@nixpkgs.nixlore.dev>
In-Reply-To: <49270.patch.56e925efc9d2@nixpkgs.nixlore.dev>
References: <49270@nixpkgs.nixlore.dev> <49270.patch.56e925efc9d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49270#discussion_r228727080
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pinentry/default.nix b/pkgs/tools/security/pinentry/default.nix
> @@ -16,13 +44,11 @@ stdenv.mkDerivation rec {
> [...]
> -  buildInputs = [ libgpgerror libassuan libcap libsecret gtk2 gcr ncurses qt ];
> -
> -  prePatch = ''
> -    substituteInPlace pinentry/pinentry-curses.c --replace ncursesw ncurses
> -  '';
> +  nativeBuildInputs = [ pkgconfig ];
> +  buildInputs = [ libgpgerror libassuan libcap libsecret ]
> +    ++ flatten (flip map flavours (f: flavourInfo.${f}.buildInputs or []));

Why not just

```suggestion
    ++ concatMap (f: flavourInfo.${f}.buildInputs or []) flavours;
```

Hopefully, there will not be multiple levels of nested lists.
