From: "tscholak" <tscholak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch: 1.0.0 -> 1.2.0
Date: Wed, 04 Sep 2019 15:19:29 +0000
Message-ID: <65041.rc320820610@nixpkgs.nixlore.dev>
In-Reply-To: <65041.rc320050069@nixpkgs.nixlore.dev>
References: <65041@nixpkgs.nixlore.dev> <65041.rc320050069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65041#discussion_r320820610
X-GitHub-Login: tscholak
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

@stites I merged this commit into my `nix` branch, and it had the desired (?) effect of skipping all tests for pytorch.
