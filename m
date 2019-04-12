From: "couchemar" <couchemar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.nltk: 3.2.5 -> 3.4
Date: Fri, 12 Apr 2019 09:10:46 +0000
Message-ID: <59204.rc274823597@nixpkgs.nixlore.dev>
In-Reply-To: <59204.rc274317989@nixpkgs.nixlore.dev>
References: <59204@nixpkgs.nixlore.dev> <59204.rc274317989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59204#discussion_r274823597
X-GitHub-Login: couchemar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nltk/default.nix b/pkgs/development/python-modules/nltk/default.nix
> @@ -1,17 +1,21 @@
> [...]
> -  propagatedBuildInputs = [ six ];
> +  propagatedBuildInputs = [ six ] ++ lib.optional (!isPy3k) singledispatch;
> 
> -  disabled = pythonOlder "2.7" || pythonOlder "3.4" && (pythonAtLeast "3.0");
> +  # TODO: remove patch during update to new version
> +  patchPhase = ''
> +  sed -ie 's/singledispatch/singledispatch; python_version < \\"3.4\\"/g' setup.py
> +  '';

@dotlambda @matthiasbeyer https://github.com/NixOS/nixpkgs/pull/59204/commits/2e5aceadb86c32f391708930e6ec17d5076825ea Please check
