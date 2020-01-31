From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.scs: init at 2.1.1
Date: Fri, 31 Jan 2020 00:55:56 +0000
Message-ID: <78897.rc373271630@nixpkgs.nixlore.dev>
In-Reply-To: <78897.patch.404163efc7b6@nixpkgs.nixlore.dev>
References: <78897@nixpkgs.nixlore.dev> <78897.patch.404163efc7b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78897#discussion_r373271630
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scs/default.nix b/pkgs/development/python-modules/scs/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  disabled = pythonOlder "3.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "bodono";
> +    repo = "scs-python";
> +    rev = "f02abdc0e2e0a5851464e30f6766ccdbb19d73f0"; # need to choose commit manually, untagged
> +    sha256 = "01ghvyylxql7jvdcwy65wf7y5qykqyqkbysy402zfhgmm9dxizgv";
> +    fetchSubmodules = true;

https://github.com/bodono/scs-python/blob/master/setup.py
If you look at what the upstream src repo and `setup.py` are doing, it appears they're shipping the `scs` C library as a git submodule, then having python recompile it from scratch.

In the nix distro, we generally prefer to have the C package stand-alone, then have the python package just link the package as a proper distribution dependency without vendoring.  An example of a package that does this is pyarrow:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/pyarrow/default.nix
