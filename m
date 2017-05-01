From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoPackage: fix preFixup failing
Date: Mon, 01 May 2017 10:04:27 +0000
Message-ID: <24942.rc114113821@nixpkgs.nixlore.dev>
In-Reply-To: <24942.rc111679872@nixpkgs.nixlore.dev>
References: <24942@nixpkgs.nixlore.dev> <24942.rc111679872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24942#discussion_r114113821
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -184,7 +184,7 @@ go.stdenv.mkDerivation (
>    '';
>  
>    preFixup = preFixup + ''
> -    find $bin/bin -type f -exec ${removeExpr removeReferences} '{}' +
> +    find $bin/bin -type f -exec ${removeExpr removeReferences} '{}' + || true

I would assume that find was unhappy not to find any files
