From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP:Refactor Idris packaging infrastructure
Date: Thu, 09 Nov 2017 23:05:08 +0000
Message-ID: <31327.rc150113697@nixpkgs.nixlore.dev>
In-Reply-To: <31327.rc149454250@nixpkgs.nixlore.dev>
References: <31327@nixpkgs.nixlore.dev> <31327.rc149454250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31327#discussion_r150113697
X-GitHub-Login: mpickering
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

I also don't like the inherit style but I will admit that it is very commonly used so I will change that.
