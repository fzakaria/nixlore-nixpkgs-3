From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.dkimpy: 0.6.2 -> 0.8.1
Date: Sun, 08 Jul 2018 14:17:39 +0000
Message-ID: <43219.rc200842202@nixpkgs.nixlore.dev>
In-Reply-To: <43219.rc200841771@nixpkgs.nixlore.dev>
References: <43219@nixpkgs.nixlore.dev> <43219.rc200841771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43219#discussion_r200842202
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dkimpy/default.nix b/pkgs/development/python-modules/dkimpy/default.nix
> @@ -1,38 +1,28 @@
> [...]
>      url = "https://launchpad.net/${pname}/${majorversion}/${majorversion}.${minorversion}/+download/${pname}-${version}.tar.gz";
> -    sha256 = "1hagz8qk0v4ijfbcdq4z28bpgr2mkpr498z76i1vam2d50chmakl";
> +    sha256 = "125xakqg2j5jp4k5kafpnpazh9d97ysgayrsgpvm3nkdj4g8hw1j";
>    };
>  
>    checkInputs = [ pytest ];
> -  propagatedBuildInputs =  [ openssl dnspython ];
> +  propagatedBuildInputs =  [ openssl dnspython pynacl authres ];

My assumption was that since one of the tools (dknewkey) needs an openssl binary, this would have to be part of the path - and thus be a propagated input. Is that not the case?
