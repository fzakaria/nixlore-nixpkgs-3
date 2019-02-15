From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuxtyping: init at 1.8.3
Date: Fri, 15 Feb 2019 03:36:20 +0000
Message-ID: <55490.rc257095503@nixpkgs.nixlore.dev>
In-Reply-To: <55490.patch.773bd62dc916@nixpkgs.nixlore.dev>
References: <55490@nixpkgs.nixlore.dev> <55490.patch.773bd62dc916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55490#discussion_r257095503
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/tuxtype/default.nix b/pkgs/games/tuxtype/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  name = "tuxtype-${version}";
> +
> +  src = fetchurl {
> +    url = "https://github.com/tux4kids/tuxtype/archive/upstream/${version}.tar.gz";
> +    sha256 = "0cv935ir14cd2c8bgsxxpi6id04f61170gslakmwhxn6r3pbw0lp";
> +  };
> +
> +  patchPhase = ''

use `postPatch` so that `patches` can still work.
