From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] matrix-synapse: 0.27.2 -> 0.27.4
Date: Sun, 22 Apr 2018 03:20:49 +0000
Message-ID: <39285.rc183224388@nixpkgs.nixlore.dev>
In-Reply-To: <39285.patch.63901546df7b@nixpkgs.nixlore.dev>
References: <39285@nixpkgs.nixlore.dev> <39285.patch.63901546df7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39285#discussion_r183224388
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/canonicaljson/default.nix b/pkgs/development/python-modules/canonicaljson/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    sha256 = "1q50zk9a0r7kd56rdf9cgyxxj7vy54j96sgh8vc8jhmsvdv8dzh6";
> +  };
> +
> +  propagatedBuildInputs = [
> +    frozendict simplejson six
> +  ];
> +
> +  meta = {

```meta = with stdenv.lib; {``` and drop stdenv.lib below
