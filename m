From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fixes for CUDA and Tensorflow update
Date: Tue, 20 Feb 2018 21:44:08 +0000
Message-ID: <31507.rc169469676@nixpkgs.nixlore.dev>
In-Reply-To: <31507.patch.8aeea493a5d3@nixpkgs.nixlore.dev>
References: <31507@nixpkgs.nixlore.dev> <31507.patch.8aeea493a5d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31507#discussion_r169469676
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -87,101 +95,63 @@ let
> [...]
>  
> +  propagatedBuildInputs = [ numpy six protobuf absl-py ]
> +                 ++ lib.optional (!isPy3k) mock
> +                 ++ lib.optionals (pythonOlder "3.4") [ backports_weakref enum34 ]
> +                 ++ lib.optional withTensorboard tensorflow-tensorboard;
> +
> +  # For some reason, CUDA is not retained in RPATH.
>    doInstallCheck = true;

Considering in `buildPython*` the `checkPhase` corresponds to `installCheckPhase`, I suggest removing `doCheck = false;` and setting instead `checkPhase` (but of course with the comment that the actual tests are slow and impure).
