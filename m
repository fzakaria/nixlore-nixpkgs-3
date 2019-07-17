From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Fix 8 python packages in python-unstable
Date: Wed, 17 Jul 2019 01:25:05 +0000
Message-ID: <64952.rc304186971@nixpkgs.nixlore.dev>
In-Reply-To: <64952.rc304185324@nixpkgs.nixlore.dev>
References: <64952@nixpkgs.nixlore.dev> <64952.rc304185324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64952#discussion_r304186971
X-GitHub-Login: costrouc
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

Whoops that was not intentional. I have a tool that auto generates the derivations and I forgot to add him back in. I will add him back
