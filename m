From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.osqp: init at 0.6.1
Date: Thu, 30 Jan 2020 19:01:44 +0000
Message-ID: <78883.rc373134465@nixpkgs.nixlore.dev>
In-Reply-To: <78883.rc373122195@nixpkgs.nixlore.dev>
References: <78883@nixpkgs.nixlore.dev> <78883.rc373122195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78883#discussion_r373134465
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/osqp/default.nix b/pkgs/development/python-modules/osqp/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  propagatedBuildInputs = [
> +    numpy
> +    future
> +  ];
> +
> +  checkInputs = [ scipy pytestCheckHook mkl ];
> +  preCheck = ''
> +    export LD_LIBRARY_PATH="${mkl}/lib/":$LD_LIBRARY_PATH;

As far as I can tell, MKL is an optional runtime dependency. https://github.com/oxfordcontrol/osqp/blob/d7eeb245d5b7f0195bfc35b6cb71f4570d7ca18b/docs/get_started/linear_system_solvers.rst

It comes with a system solver built in, but if MKL is available it uses it for faster/larger problems.
