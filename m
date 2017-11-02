From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix source root locations.
Date: Thu, 02 Nov 2017 13:58:37 +0000
Message-ID: <31132.rc148539739@nixpkgs.nixlore.dev>
In-Reply-To: <31132.patch.8904ce343a67@nixpkgs.nixlore.dev>
References: <31132@nixpkgs.nixlore.dev> <31132.patch.8904ce343a67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31132#discussion_r148539739
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ldc/default.nix b/pkgs/development/compilers/ldc/default.nix
> @@ -11,24 +11,28 @@ stdenv.mkDerivation rec {
> [...]
>    })
>    (fetchFromGitHub {
>      owner = "ldc-developers";
>      repo = "dmd-testsuite";
>      rev = "ldc-v${version}";
>      sha256 = "0dmdkp220gqhxjrmrjfkf0vsvylwfaj70hswavq4q3v4dg17pzmj";
> +    name = "dmd-testsuite-ldc-v${version}-src";
>    })

Unsure if this is proper way to deal with derivation with multiple sources.
