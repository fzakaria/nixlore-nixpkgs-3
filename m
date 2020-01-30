From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.osqp: init at 0.6.1
Date: Thu, 30 Jan 2020 18:37:42 +0000
Message-ID: <78883.rc373122195@nixpkgs.nixlore.dev>
In-Reply-To: <78883.patch.1fe4c0949d32@nixpkgs.nixlore.dev>
References: <78883@nixpkgs.nixlore.dev> <78883.patch.1fe4c0949d32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78883#discussion_r373122195
X-GitHub-Login: jonringer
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

is mkl needed at runtime? or just part of the tests?
