From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Enable multiple outputs for haskell packages.
Date: Mon, 21 Aug 2017 12:41:30 +0000
Message-ID: <27209.rc134221932@nixpkgs.nixlore.dev>
In-Reply-To: <27209.patch.cd24744506cb@nixpkgs.nixlore.dev>
References: <27209@nixpkgs.nixlore.dev> <27209.patch.cd24744506cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27209#discussion_r134221932
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -803,7 +803,7 @@ with pkgs;
>      executableToolDepends = [ makeWrapper ];
>      postInstall = ''
>        wrapProgram $out/bin/stack2nix \
> -        --prefix PATH ":" "${git}/bin:${cabal2nix}/bin:${cabal-install}/bin:${stack}/bin"
> +        --prefix PATH ":" "${git}/bin:${stdenv.lib.getBin cabal2nix}/bin:${stdenv.lib.getBin cabal-install}/bin:${stdenv.lib.getBin stack}/bin"
>      '';

`lib.makeBinPath [ git cabal2nix cabal-install stack ]`
