From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-synapse: 0.34.0.1 -> 0.34.1.1
Date: Fri, 11 Jan 2019 14:27:13 +0000
Message-ID: <53797.rc247132146@nixpkgs.nixlore.dev>
In-Reply-To: <53797.rc247124148@nixpkgs.nixlore.dev>
References: <53797@nixpkgs.nixlore.dev> <53797.rc247124148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53797#discussion_r247132146
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysaml2/default.nix b/pkgs/development/python-modules/pysaml2/default.nix
> @@ -1,21 +1,32 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "0xlbr52vzx1j9sg65jhqv01vp4a49afjy03lc2zb0ggx0xxzngvb";
>    };
>  
>    propagatedBuildInputs = [ cryptography defusedxml future pyopenssl dateutil pytz requests six ];
>  
> -  doCheck = false;
> +  checkInputs = [ mock pyasn1 pymongo pytest responses xmlsec ];

You're right. It's a runtime dependency. Fixed that.
