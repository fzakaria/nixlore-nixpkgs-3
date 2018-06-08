From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hiawatha: GitHub -> GitLab, clean-up
Date: Fri, 08 Jun 2018 01:02:24 +0000
Message-ID: <41653.rc193929190@nixpkgs.nixlore.dev>
In-Reply-To: <41653.patch.daef5308ecd8@nixpkgs.nixlore.dev>
References: <41653@nixpkgs.nixlore.dev> <41653.patch.daef5308ecd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41653#discussion_r193929190
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/hiawatha/default.nix b/pkgs/servers/http/hiawatha/default.nix
> @@ -1,50 +1,50 @@
> [...]
> +    owner = "hsleisink";
> +    repo = "hiawatha";
> +    rev = "v${version}";
> +    sha256 = "1428byx0xpzzwyc0j157q70sjx18dykvg6fd5vp70kj85ank0xpa";
>    };
>  
> -  buildInputs =  [ cmake libxslt zlib libxml2 ] ++ stdenv.lib.optional enableSSL openssl ;
> +  buildInputs =  [ cmake ninja libxslt libxml2 ];

At least `cmake` and `ninja` should go to `nativeBuildInputs`.
