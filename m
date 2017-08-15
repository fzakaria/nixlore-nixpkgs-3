From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Graphite
Date: Tue, 15 Aug 2017 14:48:55 +0000
Message-ID: <28297.rc133209175@nixpkgs.nixlore.dev>
In-Reply-To: <28297.patch.9b0eebabbc7b@nixpkgs.nixlore.dev>
References: <28297@nixpkgs.nixlore.dev> <28297.patch.9b0eebabbc7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28297#discussion_r133209175
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -25665,21 +25657,18 @@ EOF
> [...]
>      src = pkgs.fetchurl rec {
>        url = "mirror://pypi/g/graphite-web/${name}.tar.gz";
> -      sha256 = "1c0kclbv8shv9nvjx19wqm4asia58s3qmd9fapchc6y9fjpjax6q";
> +      sha256 = "0q8bwlj75jqyzmazfsi5sa26xl58ssa8wdxm2l4j0jqyn8xpfnmc";
>      };
>  
> -    propagatedBuildInputs = with self; [ django django_tagging_0_3 whisper pycairo ldap memcached pytz ];
> +    propagatedBuildInputs = with self; [ django_1_8 (django_tagging.override { django = django_1_8; }) whisper pycairo ldap memcached pytz urllib3 cairocffi scandir pyparsing ];

No overriding within the package set. All Django packages will need to depend just on `django`, and not on a specific version. If you application needs a specific version, then you need to override the whole Python package set when deploying it.
