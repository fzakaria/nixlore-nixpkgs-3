From: "sephalon" <sephalon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fmt: minor refactor
Date: Sun, 28 Oct 2018 13:05:14 +0000
Message-ID: <49329.rc228747826@nixpkgs.nixlore.dev>
In-Reply-To: <49329.rc228743269@nixpkgs.nixlore.dev>
References: <49329@nixpkgs.nixlore.dev> <49329.rc228743269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49329#discussion_r228747826
X-GitHub-Login: sephalon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fmt/default.nix b/pkgs/development/libraries/fmt/default.nix
> @@ -3,29 +3,41 @@
> [...]
>      rev = "${version}";
>      sha256 = "1cd8yq8va457iir1hlf17ksx11fx2hlb8i4jml8gj1875pizm0pk";
>    };
> -  nativeBuildInputs = [ cmake ];
> +
> +  outputs = [ "out" "dev" ];
> +
> +  buildInputs = [ cmake ];

Ups, that move was a mistake. Fixed.
