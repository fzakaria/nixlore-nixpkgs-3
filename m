From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] certbot, acme: 0.24.0 -> 0.30.2
Date: Sun, 09 Dec 2018 17:29:35 +0000
Message-ID: <51690.rc240045603@nixpkgs.nixlore.dev>
In-Reply-To: <51690.patch.44c84d10f391@nixpkgs.nixlore.dev>
References: <51690@nixpkgs.nixlore.dev> <51690.patch.44c84d10f391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51690#discussion_r240045603
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/acme/default.nix b/pkgs/development/python-modules/acme/default.nix
> @@ -20,11 +22,11 @@ buildPythonPackage rec {
> [...]
> -    cryptography pyasn1 pyopenssl pyRFC3339 pytz requests six werkzeug mock
> -    ndg-httpsclient josepy
> +    cryptography pyasn1 pyopenssl pyRFC3339 pytz requests requests-toolbelt six
> +    werkzeug mock ndg-httpsclient josepy
>    ];
>  
> -  checkInputs = [ nose ];
> +  checkInputs = [ nose pytest ];

I think `nose` is no longer needed.
