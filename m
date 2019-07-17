From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Fix 8 python packages in python-unstable
Date: Wed, 17 Jul 2019 01:14:58 +0000
Message-ID: <64952.rc304185324@nixpkgs.nixlore.dev>
In-Reply-To: <64952.patch.bf5407923048@nixpkgs.nixlore.dev>
References: <64952@nixpkgs.nixlore.dev> <64952.patch.bf5407923048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64952#discussion_r304185324
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jsonschema/default.nix b/pkgs/development/python-modules/jsonschema/default.nix
> @@ -1,31 +1,51 @@
> [...]
> -  meta = with stdenv.lib; {
> -    homepage = https://github.com/Julian/jsonschema;
> +  meta = with lib; {
>      description = "An implementation of JSON Schema validation for Python";
> +    homepage = https://github.com/Julian/jsonschema;
>      license = licenses.mit;
> -    maintainers = with maintainers; [ domenkozar ];
> +    maintainers = [ maintainers.costrouc ];

is @domenkozar ok with the change ?
