From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: implement most of #33599
Date: Thu, 26 Apr 2018 14:57:10 +0000
Message-ID: <39464.rc184420393@nixpkgs.nixlore.dev>
In-Reply-To: <39464.patch.9345fc51d111@nixpkgs.nixlore.dev>
References: <39464@nixpkgs.nixlore.dev> <39464.patch.9345fc51d111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39464#discussion_r184420393
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -20,7 +20,7 @@ in
>  , buildTools ? [], libraryToolDepends ? [], executableToolDepends ? [], testToolDepends ? [], benchmarkToolDepends ? []
>  , configureFlags ? []
>  , description ? ""
> -, doCheck ? !isCross && (stdenv.lib.versionOlder "7.4" ghc.version)

Keep this since `crossAttrs` is not a good thing per below.
