From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.qiskit: 0.14.0 -> 0.17.0
Date: Wed, 29 Jan 2020 17:35:25 +0000
Message-ID: <78772.rc372528085@nixpkgs.nixlore.dev>
In-Reply-To: <78772.rc372495656@nixpkgs.nixlore.dev>
References: <78772@nixpkgs.nixlore.dev> <78772.rc372495656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78772#discussion_r372528085
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/osqp/default.nix b/pkgs/development/python-modules/osqp/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  propagatedBuildInputs = [
> +    numpy
> +    future
> +  ];
> +
> +  doCheck = true;
> +  checkInputs = [ scipy pytestCheckHook mkl ];
> +  dontUseSetuptoolsCheck = true;

``pytestCheckHook`` runs pytest automatically. Setuptools Check doesn't work with several of these packages.
