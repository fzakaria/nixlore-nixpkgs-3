From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Generalize building of Elixir interpreter
Date: Sat, 24 Jun 2017 09:59:57 +0000
Message-ID: <26716.rc123874639@nixpkgs.nixlore.dev>
In-Reply-To: <26716.patch.a19f9668f219@nixpkgs.nixlore.dev>
References: <26716@nixpkgs.nixlore.dev> <26716.patch.a19f9668f219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26716#discussion_r123874639
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/lib.nix b/pkgs/development/beam-modules/lib.nix
> @@ -43,4 +43,31 @@ rec {
> [...]
> +
> +  Please note that "mkDerivation" defined here is the one called from 1.4.nix
> +  and similar files.
> +  */
> +  callElixir = drv: vsn: args:
> +    let
> +      inherit (stdenv.lib) versionAtLeast;
> +      builder = callPackage ../../development/interpreters/elixir/generic-builder.nix args;

You can drop `../development` in this path, since you are already under `development` directory
