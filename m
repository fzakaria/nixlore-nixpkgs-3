From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.atomman: init at 1.2.3
Date: Tue, 30 Oct 2018 12:39:22 +0000
Message-ID: <48183.rc229288558@nixpkgs.nixlore.dev>
In-Reply-To: <48183.rc229288426@nixpkgs.nixlore.dev>
References: <48183@nixpkgs.nixlore.dev> <48183.rc229288426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48183#discussion_r229288558
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/atomman/default.nix b/pkgs/development/python-modules/atomman/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    sha256 = "9eb6acc5497263cfa89be8d0f383a9a69f0726b4ac6798c1b1d96f26705ec09c";
> +  };
> +
> +  checkInputs = [ pytest ];
> +  propagatedBuildInputs = [ xmltodict datamodeldict numpy matplotlib scipy pandas cython numericalunits ];
> +
> +  # tests not included with Pypi release
> +  doCheck = false;

You should enable tests once a new version with this PR merged is released.
