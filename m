From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.authlib: init at 0.13
Date: Thu, 14 Nov 2019 08:17:42 +0000
Message-ID: <73290.rc346173824@nixpkgs.nixlore.dev>
In-Reply-To: <73290.rc346087015@nixpkgs.nixlore.dev>
References: <73290@nixpkgs.nixlore.dev> <73290.rc346087015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73290#discussion_r346173824
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/authlib/default.nix b/pkgs/development/python-modules/authlib/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    repo = "authlib";
> +    rev = "v${version}";
> +    sha256 = "1nv0jbsaqr9qjn7nnl55s42iyx655k7fsj8hs69652lqnfn5y3d5";
> +  };
> +
> +  propagatedBuildInputs = [ cryptography requests ];
> +
> +  # FIXME import individually

Ah, that was leftover while still having the `with python3.pkgs;` inside, sorry. Fixed.
