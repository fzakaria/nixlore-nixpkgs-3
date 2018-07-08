From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.dkimpy: 0.6.2 -> 0.8.1
Date: Sun, 08 Jul 2018 14:21:49 +0000
Message-ID: <43219.rc200842342@nixpkgs.nixlore.dev>
In-Reply-To: <43219.rc200841771@nixpkgs.nixlore.dev>
References: <43219@nixpkgs.nixlore.dev> <43219.rc200841771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43219#discussion_r200842342
X-GitHub-Login: dotlambda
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

If it's needed in the path, then one of the following solutions should be used:
- Patch the path into the source code as you're doing it for `dknewkey` (preferred)
- Use `makeWrapper`

So, if the `substituteInPlace` you're doing patches all places where `openssl` is called you should be fine and won't need `openssl` in `*buildInputs`.
