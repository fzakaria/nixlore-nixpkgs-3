From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix source root locations.
Date: Thu, 02 Nov 2017 13:58:20 +0000
Message-ID: <31132.rc148539637@nixpkgs.nixlore.dev>
In-Reply-To: <31132.patch.8904ce343a67@nixpkgs.nixlore.dev>
References: <31132@nixpkgs.nixlore.dev> <31132.patch.8904ce343a67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31132#discussion_r148539637
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dmd/2.067.1.nix b/pkgs/development/compilers/dmd/2.067.1.nix
> @@ -17,18 +17,21 @@ stdenv.mkDerivation rec {
> [...]
>    })
>    (fetchFromGitHub {
>      owner = "dlang";
>      repo = "phobos";
>      rev = "v${version}";
>      sha256 = "0fywgds9xvjcgnqxmpwr67p3wi2m535619pvj159cgwv5y0nr3p1";
> +    name = "phobos-v${version}-src";
>    })

Unsure if this is proper way to deal with derivation with multiple sources.
