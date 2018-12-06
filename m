From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyflame: also install flame-chart-json
Date: Thu, 06 Dec 2018 11:30:27 +0000
Message-ID: <51619.rc239419091@nixpkgs.nixlore.dev>
In-Reply-To: <51619.patch.6b9bcfe6fd8b@nixpkgs.nixlore.dev>
References: <51619@nixpkgs.nixlore.dev> <51619.patch.6b9bcfe6fd8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51619#discussion_r239419091
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/profiling/pyflame/default.nix b/pkgs/development/tools/profiling/pyflame/default.nix
> @@ -25,6 +25,14 @@ stdenv.mkDerivation rec {
>      # some tests will fail in the sandbox
>      substituteInPlace tests/test_end_to_end.py \
>        --replace 'skipif(IS_DOCKER' 'skipif(True'
> +
> +    # don't use patchShebangs here to be explicit about the python version
> +    substituteInPlace utils/flame-chart-json \
> +      --replace '#usr/bin/env python' '${python3.interpreter}'

oh, this is still incorrect.
