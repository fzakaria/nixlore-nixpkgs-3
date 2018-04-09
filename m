From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: make hass cloud integration work
Date: Mon, 09 Apr 2018 16:42:56 +0000
Message-ID: <38653.rc180157782@nixpkgs.nixlore.dev>
In-Reply-To: <38653.r110529762@nixpkgs.nixlore.dev>
References: <38653@nixpkgs.nixlore.dev> <38653.r110529762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38653#discussion_r180157782
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-jose-cryptodome/default.nix b/pkgs/development/python-modules/python-jose-cryptodome/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  version = "1.3.2";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0vl22411k394biizkjqg1ydclbf6fw5hxixzm1g7jlpzx4z6j9lj";
> +  };
> +
> +  propagatedBuildInputs = [ cryptography ecdsa future pycryptodome_3_3 six ];

You can probably just patch `requirements.txt` in `postPatch`.
