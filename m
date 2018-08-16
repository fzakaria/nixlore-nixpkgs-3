From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] global-platform-pro: init at 0.3.10-rc11
Date: Thu, 16 Aug 2018 15:04:08 +0000
Message-ID: <44288.rc210632374@nixpkgs.nixlore.dev>
In-Reply-To: <44288.rc210216323@nixpkgs.nixlore.dev>
References: <44288@nixpkgs.nixlore.dev> <44288.rc210216323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44288#discussion_r210632374
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/global-platform-pro/default.nix b/pkgs/development/tools/global-platform-pro/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +    '') ];
> +
> +    deps = stdenv.mkDerivation {
> +        name = "${name}-deps";
> +        inherit src patches;
> +        nativeBuildInputs = [ jdk maven ];
> +        buildPhase = ''
> +            while mvn package -Dmaven.repo.local=$out/.m2 -Dmaven.wagon.rto=5000; [ $? = 1 ]; do

This is part of the code copy/pasted and adapted from the `gephy` package. Basically copied it and twisted it until it compiled, I don't really understand maven :/

That said for your questions:
 * Done
 * I… think it is. Tried building with `while ! mvn package …` and it appears to build, at least :)
 * AFAIK it just re-attempts downloading the dependencies every time the download fails. I guess the author of the `gephy` derivation put it there due to unreliability of the maven repository, and so let it here because it's hard to know whether I'm just having luck downloading all at once or not :)
 * It can download thanks to it being a fixed-output derivation :) (the `outputHash*` variables)
