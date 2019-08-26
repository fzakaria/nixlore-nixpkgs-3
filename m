From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Crystal package builder
Date: Mon, 26 Aug 2019 17:57:11 +0000
Message-ID: <67510.rc317722192@nixpkgs.nixlore.dev>
In-Reply-To: <67510.rc317690924@nixpkgs.nixlore.dev>
References: <67510@nixpkgs.nixlore.dev> <67510.rc317690924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67510#discussion_r317722192
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/crystal/build-package.nix b/pkgs/development/compilers/crystal/build-package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  crystalLib = linkFarm "crystal-lib" (lib.mapAttrsToList (name: value: {
> +    inherit name;
> +    path = fetchFromGitHub value;
> +  }) (import shardsFile));
> +
> +  defaultOptions = [ "--release" "--progress" "--no-debug" "--verbose" ];
> +
> +in stdenv.mkDerivation (mkDerivationArgs // {

@manveru For all attributes I'm setting in the derivation, I'm also propagating the ones from `args` (if any). This order is needed because otherwise e.g. the users `buildInputs` would override our changed `buildInputs` which contains crystal.
