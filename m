From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python beaker: 1.8.0 -> 1.10.1 fix building on hydra
Date: Wed, 27 Mar 2019 12:08:10 +0000
Message-ID: <58231.rc269528023@nixpkgs.nixlore.dev>
In-Reply-To: <58231.patch.d94b1138592b@nixpkgs.nixlore.dev>
References: <58231@nixpkgs.nixlore.dev> <58231.patch.d94b1138592b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58231#discussion_r269528023
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beaker/default.nix b/pkgs/development/python-modules/beaker/default.nix
> @@ -2,42 +2,67 @@
> [...]
> +  ];
> +
> +  prePatch = (if isPy3k then ''
> +    substituteInPlace setup.py \
> +      --replace "python-memcached" "python3-memcached"
> +    ''  else "") + ''
> +
> +    rm tests/test_memcached.py

Add a comment on why this is necessary. Probably needs a server?
