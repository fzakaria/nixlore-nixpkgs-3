From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.manticore: init at 0.3.5
Date: Wed, 21 Oct 2020 13:20:54 +0000
Message-ID: <85810.rc509272383@nixpkgs.nixlore.dev>
In-Reply-To: <85810.rc508442290@nixpkgs.nixlore.dev>
References: <85810@nixpkgs.nixlore.dev> <85810.rc508442290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85810#discussion_r509272383
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crytic-compile/default.nix b/pkgs/development/python-modules/crytic-compile/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +, lib
> +, pysha3
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "crytic-compile";
> +  version = "0.1.9";
> +  disabled = isPy27;

A lot of packages will require a specific python version (e.g. https://github.com/Qiskit/qiskit-terra/blob/837e79b0396609a5677fd6d42c1f495d3ee62858/setup.py#L107, I would write ``disabled = pythonOlder "3.6";``)
It looks like ``crytic-compile`` requires the same thing.
