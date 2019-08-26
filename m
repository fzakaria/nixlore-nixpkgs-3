From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Crystal package builder
Date: Mon, 26 Aug 2019 16:45:05 +0000
Message-ID: <67510.rc317690924@nixpkgs.nixlore.dev>
In-Reply-To: <67510.patch.a3aec20f266c@nixpkgs.nixlore.dev>
References: <67510@nixpkgs.nixlore.dev> <67510.patch.a3aec20f266c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67510#discussion_r317690924
X-GitHub-Login: manveru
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

Wouldn't it be nicer to allow overriding of all attributes by inverting the merge order?
