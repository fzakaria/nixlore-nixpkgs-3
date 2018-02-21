From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] papis: 0.5.2 -> 0.5.3
Date: Wed, 21 Feb 2018 16:37:58 +0000
Message-ID: <35252.rc169699223@nixpkgs.nixlore.dev>
In-Reply-To: <35252.patch.00c59077e215@nixpkgs.nixlore.dev>
References: <35252@nixpkgs.nixlore.dev> <35252.patch.00c59077e215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35252#discussion_r169699223
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/papis/default.nix b/pkgs/tools/misc/papis/default.nix
> @@ -1,40 +1,53 @@
> [...]
> +    sed -i 's/--set dir=hello //' tests/bash/test_default.sh
> +
> +    # This test has been disabled since it requires a network connaction
> +    sed -i 's/test_downloader_getter(self):/disabled_test_downloader_getter(self):/' papis/downloaders/tests/test_main.py
> +
>      export HOME=$(pwd)/check-phase
> +    make test
> +    make test-non-pythonic

`SH=${bashInteractive}/bin/bash make test-non-pythonic` should solve the problem.
