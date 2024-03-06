From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ignite: init at 0.2.1
Date: Wed, 06 Mar 2024 02:34:35 +0000
Message-ID: <77685.rc1513737849@nixpkgs.nixlore.dev>
In-Reply-To: <77685.patch.1c613434c5c0@nixpkgs.nixlore.dev>
References: <77685@nixpkgs.nixlore.dev> <77685.patch.1c613434c5c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77685#discussion_r1513737849
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynvml/default.nix b/pkgs/development/python-modules/pynvml/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  propagatedBuildInputs = [ cudatoolkit ];
> +
> +  doCheck = false;  # no tests in PyPi dist
> +  pythonImportsCheck = [ "pynvml" "pynvml.smi" ];
> +
> +  meta = with lib; {
> +    description = "Python bindings for the NVIDIA Management Library";
> +    homepage = https://www.nvidia.com;

This is not a proper homepage! Fixed in https://github.com/NixOS/nixpkgs/pull/293631.
