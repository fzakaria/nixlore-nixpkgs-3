From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] papis: 0.5.2 -> 0.5.3
Date: Wed, 21 Feb 2018 12:46:47 +0000
Message-ID: <35252.rc169625214@nixpkgs.nixlore.dev>
In-Reply-To: <35252.rc169622785@nixpkgs.nixlore.dev>
References: <35252@nixpkgs.nixlore.dev> <35252.rc169622785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35252#discussion_r169625214
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/papis/default.nix b/pkgs/tools/misc/papis/default.nix
> @@ -1,40 +1,52 @@
> [...]
> +
>    # Papis tries to create the config folder under $HOME during the tests
> -  preCheck = ''
> +  checkPhase = ''
>      mkdir -p check-phase
> +    patchShebangs tests
> +    sed -i "s|^papis |$out/bin/papis |" tests/bash/test_default.sh
> +    sed -i "s|papis |$out/bin/papis |" tests/bash/test_help.sh

better thanks
