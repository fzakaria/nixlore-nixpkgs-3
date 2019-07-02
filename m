From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] galario: init at 1.2.1
Date: Tue, 02 Jul 2019 11:32:02 +0000
Message-ID: <63853.rc299435775@nixpkgs.nixlore.dev>
In-Reply-To: <63853.rc298322177@nixpkgs.nixlore.dev>
References: <63853@nixpkgs.nixlore.dev> <63853.rc298322177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63853#discussion_r299435775
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/galario/default.nix b/pkgs/applications/science/astronomy/galario/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +  srcs = [
> +    (fetchurl {
> +      url = "https://github.com/mtazzari/galario/archive/v${version}.tar.gz";
> +      sha256 = "1m1lc6z5db6h2l719080jlh2aaaa82p1ddfzsv0kqlh6biyx6psq";
> +    })
> +    (fetchurl {
> +      url = "https://github.com/UCL/GreatCMakeCookOff/archive/v2.1.9.tar.gz";

They don't mention this in the documentation because the recipes are downloaded if `cmake` does not find them (see [CMakeLists.txt](https://github.com/mtazzari/galario/blob/89b9bef3ebdf1c5c4af999266ab45870fd478fa7/CMakeLists.txt#L43) and [cmake/LookUp-GreatCMakeCookOff.cmake](https://github.com/mtazzari/galario/blob/master/cmake/LookUp-GreatCMakeCookOff.cmake)). I could not find any other package in `nixpkgs` that use this.
