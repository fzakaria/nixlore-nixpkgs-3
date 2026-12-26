From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake-format: cleanup, fix
Date: Sat, 26 Dec 2026 19:07:45 +0000
Message-ID: <607566.rc5062325124@nixpkgs.nixlore.dev>
In-Reply-To: <607566.patch.49514c8e6dce@nixpkgs.nixlore.dev>
References: <607566@nixpkgs.nixlore.dev> <607566.patch.49514c8e6dce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607566#discussion_r5062325124
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226190745.0QW2kXl_Y_cfv5hXbZgUA_D4xkUGBGsFaVvlsnxL0nc@z>

> diff --git a/pkgs/by-name/cm/cmake-format/package.nix b/pkgs/by-name/cm/cmake-format/package.nix
> @@ -1,32 +1,57 @@
> [...]
> +      awk '/^setup\(/ { count++; if (count == 2) exit } { print }' setup.py > setup.py.tmp
> +      mv setup.py.tmp setup.py
> +    ''
> +    # Otherwise, pythonMetadataCheckPhase fails with:
> +    #   No package metadata was found for cmake-format
> +    + ''
> +      substituteInPlace setup.py \
> +        --replace \

Lets avoid introducing new `--replace`
