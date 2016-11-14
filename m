From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] django_1_5: remove
Date: Mon, 14 Nov 2016 08:25:20 +0000
Message-ID: <20195.rc87754484@nixpkgs.nixlore.dev>
In-Reply-To: <20195.patch.c0d349fb20a3@nixpkgs.nixlore.dev>
References: <20195@nixpkgs.nixlore.dev> <20195.patch.c0d349fb20a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20195#discussion_r87754484
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -27726,14 +27703,15 @@ in {
> [...]
>      src = pkgs.fetchurl rec {
>        url = "mirror://pypi/g/graphite-web/${name}.tar.gz";
> -      sha256 = "472a4403fd5b5364939aee10e78f171b1489e5f6bfe6f150ed9cae8476410114";
> +      sha256 = "1c0kclbv8shv9nvjx19wqm4asia58s3qmd9fapchc6y9fjpjax6q";
>      };
>  
> -    propagatedBuildInputs = with self; [ django_1_5 django_tagging whisper pycairo ldap memcached ];
> +    propagatedBuildInputs = with self; [ django_tagging whisper pycairo ldap memcached ];

Even if `django_tagging` has `django` as a propagated build input, `django` should be listed as direct build dependency of graphite_web.
