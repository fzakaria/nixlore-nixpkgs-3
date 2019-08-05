From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] glib,gtk: correct CLAGS for plain buildtype
Date: Mon, 05 Aug 2019 09:28:42 +0000
Message-ID: <65850.rc310514582@nixpkgs.nixlore.dev>
In-Reply-To: <65850.patch.f2eddec042da@nixpkgs.nixlore.dev>
References: <65850@nixpkgs.nixlore.dev> <65850.patch.f2eddec042da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65850#discussion_r310514582
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glib/default.nix b/pkgs/development/libraries/glib/default.nix
> @@ -98,8 +98,12 @@ stdenv.mkDerivation rec {
> [...]
> -  NIX_CFLAGS_COMPILE = (optional stdenv.isSunOS "-DBSD_COMP")
> -    ++ [ "-Wno-error=nonnull" ];
> +  NIX_CFLAGS_COMPILE = [
> +    "-Wno-error=nonnull"
> +    # Default for release buildtype but passed manually because
> +    # we're using plain
> +    "-DG_DISABLE_CAST_CHECKS"
> +  ] ++ optional stdenv.isSunOS "-DBSD_COMP";

Any idea what is this for? It originated in https://github.com/NixOS/nixpkgs/commit/8ae2a89cabb83428d5217ac8623b70935317c1b1 but I do not see any mentions in `git log -p -SBSD_COMP` in Glib repository.
