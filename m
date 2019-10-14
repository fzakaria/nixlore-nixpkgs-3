From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arion: init at 0.1.0.0
Date: Mon, 14 Oct 2019 12:40:55 +0000
Message-ID: <71092.rc334461612@nixpkgs.nixlore.dev>
In-Reply-To: <71092.patch.d3913c84da98@nixpkgs.nixlore.dev>
References: <71092@nixpkgs.nixlore.dev> <71092.patch.d3913c84da98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71092#discussion_r334461612
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/arion/default.nix b/pkgs/applications/virtualization/arion/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  optionalCabal2nixFile = ./cabal2nix-arion-compose.nix;
> +
> +  arion-compose =
> +    # Test suite needs nixpkgs as dependency which would make it quite heavy.
> +    pkgs.haskell.lib.dontCheck (
> +      if ! builtins.pathExists optionalCabal2nixFile
> +      then haskellPackages.arion-compose
> +      else haskellPackages.callPackage optionalCabal2nixFile {});

Instead of hard-coding the path `./cabal2nix-arion-compose.nix`, why not take `optionalCabal2nixFile` as an argument to this file, so you'd have something like:

```nix
{ pkgs
, haskellPackages ? pkgs.haskellPackages
, optionalCabal2nixFile ? null
}:
```

Then, the `arion-compose` expression would become:

```nix
  arion-compose =
    # Test suite needs nixpkgs as dependency which would make it quite heavy.
    if isNull optionalCabal2nixFile then haskellPackages.arion-compose else pkgs.haskell.lib.dontCheck (haskellPackages.callPackage optionalCabal2nixFile {});
```

This should make it more natural to use for most users who are used to the `callPackage` style of packages.
