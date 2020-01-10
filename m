From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pytorch-lightning: init at 0.5.3.2
Date: Fri, 10 Jan 2020 18:32:42 +0000
Message-ID: <77155.rc365371225@nixpkgs.nixlore.dev>
In-Reply-To: <77155.patch.27d0518c6342@nixpkgs.nixlore.dev>
References: <77155@nixpkgs.nixlore.dev> <77155.patch.27d0518c6342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77155#discussion_r365371225
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch-lightning/default.nix b/pkgs/development/python-modules/pytorch-lightning/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    future
> +  ];
> +  
> +  # lots of network access needed: https://gist.github.com/09b804918e5ca4b7dc55bb28ca4597f5
> +  doCheck = false;
> +
> +  # checkPhase = ''
> +  #   coverage run --source pytorch_lightning -m py.test pytorch_lightning tests pl_examples -v --doctest-modules

you don't have to run all the tests
```suggestion
  py.test pytorch_lightning tests -k 'not this_network_test'
```
