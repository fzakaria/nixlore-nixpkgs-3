From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add pkgsCross & pkgsLocal
Date: Tue, 03 Jul 2018 15:25:42 +0000
Message-ID: <42874.rc199849938@nixpkgs.nixlore.dev>
In-Reply-To: <42874.rc199570522@nixpkgs.nixlore.dev>
References: <42874@nixpkgs.nixlore.dev> <42874.rc199570522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42874#discussion_r199849938
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -117,11 +117,17 @@ let
> [...]
> +  # Convenience attributes for instantitating nixpkgs. Each of these
> +  # will instantiate a new version of allPackages. They map example
> +  # attributes to their own thing.
> +  extraPkgs = self: super: {
> +     pkgsCross = lib.mapAttrs (n: crossSystem:
> +                              nixpkgsFun { inherit crossSystem; })
> +                              lib.systems.examples;
> +     pkgsLocal = lib.mapAttrs (n: localSystem:

Maybe `pkgsForOtherSystems.<example>.{cross,native}`?
