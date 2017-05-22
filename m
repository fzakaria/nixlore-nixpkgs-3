From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nsd: 4.1.15 -> 4.1.16
Date: Mon, 22 May 2017 22:16:25 +0000
Message-ID: <26002.rc117858102@nixpkgs.nixlore.dev>
In-Reply-To: <26002.patch.e1d4e27ee957@nixpkgs.nixlore.dev>
References: <26002@nixpkgs.nixlore.dev> <26002.patch.e1d4e27ee957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26002#discussion_r117858102
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dns/nsd/default.nix b/pkgs/servers/dns/nsd/default.nix
> @@ -13,14 +13,19 @@
> [...]
>  
> -  buildInputs = [ libevent openssl ];
> +  patchPhase = ''
> +    substituteInPlace nsd-control-setup.sh.in --replace openssl ${openssl}/bin/openssl
> +    '';
> +
> +  buildInputs = [ libevent ];
> +  propagatedBuildInputs = [ openssl ];

If you're already replacing the openssl path in the shell script calling it, putting it in `propagatedBuildInputs` is not necessary except there are more scripts/tools depending on openssl being present.
