From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP:Refactor Idris packaging infrastructure
Date: Tue, 07 Nov 2017 18:03:06 +0000
Message-ID: <31327.rc149454250@nixpkgs.nixlore.dev>
In-Reply-To: <31327.patch.947e7d80b41d@nixpkgs.nixlore.dev>
References: <31327@nixpkgs.nixlore.dev> <31327.patch.947e7d80b41d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31327#discussion_r149454250
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/idris-modules/build-idris-package.nix b/pkgs/development/idris-modules/build-idris-package.nix
> @@ -2,40 +2,56 @@
> [...]
> +
>    buildPhase = ''
> -    ${idris}/bin/idris --build *.ipkg
> +    ${idris-with-packages}/bin/idris --build *.ipkg
>    '';
>  
> -  doCheck = true;
> +  doCheck = doCheck;

`inherit doCheck`, you can have multiple `inherits` at once (e.g. `inherit postUnpack doCheck;`)
