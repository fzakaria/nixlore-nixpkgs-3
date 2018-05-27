From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add dependencies of repology
Date: Sun, 27 May 2018 15:48:39 +0000
Message-ID: <41118.rc191080688@nixpkgs.nixlore.dev>
In-Reply-To: <41118.patch.05ea75f5c044@nixpkgs.nixlore.dev>
References: <41118@nixpkgs.nixlore.dev> <41118.patch.05ea75f5c044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41118#discussion_r191080688
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libversion/default.nix b/pkgs/development/python-modules/libversion/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    inherit pname version;
> +    sha256 = "18hhn7b7458lybs8z8ckh0idm7a2g4c4b5v2p9rr0lb618rchvds";
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig ];
> +  buildInputs = [ libversion ];
> +
> +  doCheck = true;

That's set automatically for python packages. I meant `libversion`, not `pythonPackages.libversion`
