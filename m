From: "ceedubs" <ceedubs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] metals: init at 0.3.2
Date: Fri, 14 Dec 2018 13:25:23 +0000
Message-ID: <51988.rc241753157@nixpkgs.nixlore.dev>
In-Reply-To: <51988.rc241709212@nixpkgs.nixlore.dev>
References: <51988@nixpkgs.nixlore.dev> <51988.rc241709212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51988#discussion_r241753157
X-GitHub-Login: ceedubs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/metals/default.nix b/pkgs/development/tools/metals/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +let
> +  baseName = "metals";
> +  version = "0.3.1";
> +  deps = stdenv.mkDerivation {
> +    name = "${baseName}-deps-${version}";
> +    buildCommand = ''
> +      export COURSIER_CACHE=$(pwd)
> +      ${coursier}/bin/coursier fetch org.scalameta:metals_2.12:${version} \

I was largely following the precedent of a few other Scala tools such as bloop, scalafmt, and scalafix. It looks like scalafmt has been using this approach for [a year](https://github.com/NixOS/nixpkgs/commit/614a6d43a7c81bdd58f5fe5e0fda682f87c1fb4d), so hopefully that's pretty good evidence that the hash is stable. It's conceivable that coursier could make a change such that changing the coursier input to this derivation would produce a different hash, but I suspect that's unlikely to be an issue in practice.
