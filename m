From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update: Zeronet, Init: pythonPackages: merkletools
Date: Mon, 09 Sep 2019 09:09:24 +0000
Message-ID: <68231.rc322136463@nixpkgs.nixlore.dev>
In-Reply-To: <68231.rc322121879@nixpkgs.nixlore.dev>
References: <68231@nixpkgs.nixlore.dev> <68231.rc322121879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68231#discussion_r322136463
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/zeronet/default.nix b/pkgs/applications/networking/p2p/zeronet/default.nix
> @@ -1,19 +1,25 @@
> [...]
> +    sha256 = "04prgicm0yjh2klcxdgwx1mvlsxxi2bdkzfcvysvixbgq20wjvdk";
>    };
>  
> -  propagatedBuildInputs = with python2Packages; [ msgpack gevent ];
> -  buildPhase = "${python2Packages.python.interpreter} -O -m compileall .";
> +  propagatedBuildInputs = with python3Packages; [
> +    gevent msgpack base58 merkletools rsa pysocks pyasn1 websocket_client
> +    gevent-websocket rencode bitcoinlib maxminddb pyopenssl

Is this required?
I have other packages that use this style, and to me, this would be introducing unneeded whitespace with no real bonus to clarification.
