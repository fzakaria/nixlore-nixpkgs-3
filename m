From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sortedcontainers: 1.5.7 -> 2.0.4
Date: Wed, 08 Aug 2018 12:37:28 +0000
Message-ID: <44653.rc208563470@nixpkgs.nixlore.dev>
In-Reply-To: <44653.rc208502209@nixpkgs.nixlore.dev>
References: <44653@nixpkgs.nixlore.dev> <44653.rc208502209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44653#discussion_r208563470
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sortedcontainers/default.nix b/pkgs/development/python-modules/sortedcontainers/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "607294c6e291a270948420f7ffa1fb3ed47384a4c08db6d1e9c92d08a6981982";
> +  };
> +
> +  # tries to run tests for all python versions and uses virtualenv weirdly
> +  doCheck = false;
> +  #buildInputs = with self; [ tox nose ];

Those lines were left over from the original. The Pypi tarball does not come with tests. So I have now set `doCheck = false;` with appropriate comment.
