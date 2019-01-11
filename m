From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-synapse: 0.34.0.1 -> 0.34.1.1
Date: Fri, 11 Jan 2019 14:01:23 +0000
Message-ID: <53797.rc247124148@nixpkgs.nixlore.dev>
In-Reply-To: <53797.patch.06c08984ae03@nixpkgs.nixlore.dev>
References: <53797@nixpkgs.nixlore.dev> <53797.patch.06c08984ae03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53797#discussion_r247124148
X-GitHub-Login: nyanloutre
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

Shouldn't xmlsec be a buildInput ? According to a dev it seems to be used at runtime.

https://github.com/IdentityPython/pysaml2/issues/474#issuecomment-343232351
