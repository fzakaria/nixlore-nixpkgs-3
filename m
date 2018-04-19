From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cypari2: init at 1.1.4
Date: Thu, 19 Apr 2018 17:11:50 +0000
Message-ID: <38782.rc182820314@nixpkgs.nixlore.dev>
In-Reply-To: <38782.patch.f5f4631e3f8d@nixpkgs.nixlore.dev>
References: <38782@nixpkgs.nixlore.dev> <38782.patch.f5f4631e3f8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38782#discussion_r182820314
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cypari2/default.nix b/pkgs/development/python-modules/cypari2/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  propagatedBuildInputs = [
> +    cysignals
> +    cython
> +    six # after 1.1.4: will not be needed
> +  ];
> +
> +  checkPhase = ''
> +    make check

This should be the default. See https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/setup.sh for future reference.
