From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch: 1.2.0 -> 1.4.1, python3Packages.ignite: 0.2.1 -> 0.3.0
Date: Fri, 01 May 2020 00:46:14 +0000
Message-ID: <75827.rc418366603@nixpkgs.nixlore.dev>
In-Reply-To: <75827.rc414240082@nixpkgs.nixlore.dev>
References: <75827@nixpkgs.nixlore.dev> <75827.rc414240082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75827#discussion_r418366603
X-GitHub-Login: stites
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

Back when I was running build matricies in pytorch-world, a fresh, single build could take anywhere from 2-8 hours depending on the configuration and machine.
