From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] WIP: improve support for crosscompiling to musl32
Date: Fri, 07 Jun 2019 19:48:24 +0000
Message-ID: <62817.rc291731367@nixpkgs.nixlore.dev>
In-Reply-To: <62817.patch.ee2ad963db94@nixpkgs.nixlore.dev>
References: <62817@nixpkgs.nixlore.dev> <62817.patch.ee2ad963db94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62817#discussion_r291731367
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libexecinfo/default.nix b/pkgs/development/libraries/libexecinfo/default.nix
> @@ -20,14 +20,11 @@ stdenv.mkDerivation rec {
> [...]
>        sha256 = "1mp8mc639b0h2s69m5z6s2h3q3n1zl298j9j0plzj7f979j76302";
>      })
> -    (fetchpatch {
> -      name = "30-linux-makefile.patch";
> -      url = https://git.alpinelinux.org/cgit/aports/plain/main/libexecinfo/30-linux-makefile.patch?id=730cdcef6901750f4029d4c3b8639ce02ee3ead1;
> -      sha256 = "1jwjz22z5cjy5h2bfghn62yl9ar8jiqhdvbwrcfavv17ihbhwcaf";
> -    })
> +    ./30-linux-makefile.patch

I wonder if alpine has a way to get ssp working?
