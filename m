From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.purepng: fix for py3.7, enable tests
Date: Fri, 03 May 2019 07:40:00 +0000
Message-ID: <60813.rc280684443@nixpkgs.nixlore.dev>
In-Reply-To: <60813.patch.b86fe70cd0eb@nixpkgs.nixlore.dev>
References: <60813@nixpkgs.nixlore.dev> <60813.patch.b86fe70cd0eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60813#discussion_r280684443
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/purepng/default.nix b/pkgs/development/python-modules/purepng/default.nix
> @@ -1,21 +1,47 @@
> [...]
> +  nativeBuildInputs = [ cython ];
> +
> +  # numpy is optional - if not supplied, tests simply have less coverage
> +  checkInputs = [ numpy ];
> +  # checkPhase begins by deleting source dir to force test execution against installed version
> +  checkPhase = ''
> +    rm -r code/png
> +    python code/test_png.py

${python.interpreter}
