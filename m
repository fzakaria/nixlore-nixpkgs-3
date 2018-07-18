From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-idris-package: add ipkgName
Date: Wed, 18 Jul 2018 15:12:26 +0000
Message-ID: <43735.rc203418426@nixpkgs.nixlore.dev>
In-Reply-To: <43735.patch.7e0f7a0b54d8@nixpkgs.nixlore.dev>
References: <43735@nixpkgs.nixlore.dev> <43735.patch.7e0f7a0b54d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43735#discussion_r203418426
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/idris-modules/build-idris-package.nix b/pkgs/development/idris-modules/build-idris-package.nix
> @@ -29,22 +34,23 @@ stdenv.mkDerivation ({
> [...]
>    '';
>  
>    installPhase = ''
> -    idris --install *.ipkg --ibcsubdir $out/libs
> -    IDRIS_DOC_PATH=$out/doc idris --installdoc *.ipkg || true
> +    idris --install ${ipkgName}.ipkg --ibcsubdir $out/libs
> +    IDRIS_DOC_PATH=$out/doc idris --installdoc ${ipkgName}.ipkg || true
> +    ${extraInstallPhase}

I think using `postInstall` in the declaration of the package should work, no extra argument to the build-idris-package function needed.
