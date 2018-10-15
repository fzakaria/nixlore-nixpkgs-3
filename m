From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] A few python package updates
Date: Mon, 15 Oct 2018 20:14:59 +0000
Message-ID: <48452.rc225301339@nixpkgs.nixlore.dev>
In-Reply-To: <48452.patch.ff473c9ec7ae@nixpkgs.nixlore.dev>
References: <48452@nixpkgs.nixlore.dev> <48452.patch.ff473c9ec7ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48452#discussion_r225301339
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2835,26 +2835,7 @@ in {
> [...]
> -    meta = {
> -      description = "JSON RPC client library";
> -      homepage = https://pypi.python.org/pypi/jsonrpclib/;
> -      license = stdenv.lib.licenses.asl20;
> -      maintainers = [ stdenv.lib.maintainers.joachifm ];
> -    };
> -  };
> +  jsonrpclib = callPackage ../development/python-modules/jsonrpclib { };

Thanks for moving this out of `python-packages.nix` :+1:
