From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch: 1.0.0 -> 1.2.0
Date: Tue, 03 Sep 2019 01:12:10 +0000
Message-ID: <65041.rc320062937@nixpkgs.nixlore.dev>
In-Reply-To: <65041.rc320050069@nixpkgs.nixlore.dev>
References: <65041@nixpkgs.nixlore.dev> <65041.rc320050069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65041#discussion_r320062937
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
> @@ -72,38 +136,55 @@ in buildPythonPackage rec {
> [...]
> +  ] ++ lib.optionals openMPISupport [ my_openmpi ]
> +    ++ lib.optional (pythonOlder "3.5") typing;
> +
> +  checkInputs = [ hypothesis ninja ];
> +  checkPhase = "${cudaStubEnv}python test/run_test.py"
> +    + " --exclude utils" # utils requires git, which is not allowed in the check phase
> +
> +    # Other tests which have been disabled in previous nix derivations of pytorch.

Sure, but maybe a better way to do this would be to leave these and pass along a `doCheck = false`? Would that work? I'm still trying to figure out the python-nix-ecosystem. I do want to make sure that people can verify that everything is functional on their box, if desired -- maybe this can just take the form of a comment.
