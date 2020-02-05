From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pythonPackages.pyscf: init at 1.7.1
Date: Wed, 05 Feb 2020 16:38:16 +0000
Message-ID: <78872.rc375370834@nixpkgs.nixlore.dev>
In-Reply-To: <78872.patch.a5e4fc6efaed@nixpkgs.nixlore.dev>
References: <78872@nixpkgs.nixlore.dev> <78872.patch.a5e4fc6efaed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78872#discussion_r375370834
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyscf/default.nix b/pkgs/development/python-modules/pyscf/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    h5py
> +    numpy
> +    scipy
> +  ];
> +
> +  PYSCF_INC_DIR = lib.string.makeLibraryPath [ libcint libxc ];

`nix-review pr 78872` shows:
```
error: while querying the derivation named 'python2.7-pyscf-1.7.0':
while evaluating the attribute 'out.outPath' at /home/timo/.cache/nixpkgs-review/pr-78872/nixpkgs/lib/customisation.nix:151:13:
while evaluating the attribute 'PYSCF_INC_DIR' of the derivation 'python2.7-pyscf-1.7.0' at /home/timo/.cache/nixpkgs-review/pr-78872/nixpkgs/pkgs/development/interpreters/python/mk-python-derivation.nix:105:3:
attribute 'string' missing, at /home/timo/.cache/nixpkgs-review/pr-78872/nixpkgs/pkgs/development/python-modules/pyscf/default.nix:47:19
```
