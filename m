From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch: 1.2.0 -> 1.4.1, python3Packages.ignite: 0.2.1 -> 0.3.0
Date: Fri, 24 Apr 2020 02:05:52 +0000
Message-ID: <75827.rc414240082@nixpkgs.nixlore.dev>
In-Reply-To: <75827.patch.ecef2975e342@nixpkgs.nixlore.dev>
References: <75827@nixpkgs.nixlore.dev> <75827.patch.ecef2975e342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75827#discussion_r414240082
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
> @@ -174,33 +201,44 @@ in buildPythonPackage rec {
> [...]
> -    ++ lib.optional (pythonOlder "3.5") typing
> -    ++ lib.optionals tensorboardSupport [pillow six future tensorflow-tensorboard];
> +    ++ lib.optional (pythonOlder "3.5") typing;
>  
> -  checkInputs = [ hypothesis ninja ];
> +  checkInputs = [ hypothesis ninja psutil ];
>  
>    doCheck = false; # tests take a long time for channel release, so doCheck should be overridden only when developing

How long are we talking?  Would be nice in general to run all the tests, particularly since this one is so complicated on variant ways to build and configure it.
