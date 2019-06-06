From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl: fix install_name on Darwin
Date: Thu, 06 Jun 2019 19:59:38 +0000
Message-ID: <57947.rc291347697@nixpkgs.nixlore.dev>
In-Reply-To: <57947.patch.fb883a58df70@nixpkgs.nixlore.dev>
References: <57947@nixpkgs.nixlore.dev> <57947.patch.fb883a58df70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57947#discussion_r291347697
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/mkl/default.nix b/pkgs/development/libraries/science/math/mkl/default.nix
> @@ -76,4 +87,10 @@ stdenvNoCC.mkDerivation rec {
> [...]
>    };
> -}
> + } // stdenvNoCC.lib.optionalAttrs stdenvNoCC.isLinux {
> +  # Since on Linux binaries are unmodified, we can make them
> +  # fixed-output derivations.
> +	outputHashAlgo = "sha256";
> +	outputHashMode = "recursive";
> +	outputHash = "101krzh2mjbfx8kvxim2zphdvgg7iijhbf9xdz3ad3ncgybxbdvw";

Thanks for keeping this fixed-output on Linux!
