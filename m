From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pacman: substitute paths in repo-add
Date: Mon, 10 Sep 2018 15:34:34 +0000
Message-ID: <46462.rc216369025@nixpkgs.nixlore.dev>
In-Reply-To: <46462.rc216303299@nixpkgs.nixlore.dev>
References: <46462@nixpkgs.nixlore.dev> <46462.rc216303299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46462#discussion_r216369025
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/pacman/default.nix b/pkgs/tools/package-management/pacman/default.nix
> @@ -16,6 +16,12 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ autoreconfHook pkgconfig ];
>    buildInputs = [ perl libarchive openssl zlib bzip2 lzma ];
>  
> +  postFixup = ''
> +    substituteInPlace $out/bin/repo-add \
> +      --replace bsdtar "${libarchive}/bin/bsdtar" \
> +      --replace openssl "${openssl}/bin/openssl" \

It used to use openssl for checksums, but switched to coreutils a while ago. We don't need to substitute coreutils programs, right?
