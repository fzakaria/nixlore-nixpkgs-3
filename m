From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] metals: init at 0.3.2
Date: Fri, 14 Dec 2018 10:31:28 +0000
Message-ID: <51988.rc241709212@nixpkgs.nixlore.dev>
In-Reply-To: <51988.patch.4dc6d3ff47c4@nixpkgs.nixlore.dev>
References: <51988@nixpkgs.nixlore.dev> <51988.patch.4dc6d3ff47c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51988#discussion_r241709212
X-GitHub-Login: srhb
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

Holy moly, is this really stable hash-wise? If so, that must be the cleanest solution to getting deps from maven I've ever seen.
