From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fastdtw: init at 0.3.4
Date: Mon, 03 Feb 2020 18:49:02 +0000
Message-ID: <78868.rc374275497@nixpkgs.nixlore.dev>
In-Reply-To: <78868.rc373125533@nixpkgs.nixlore.dev>
References: <78868@nixpkgs.nixlore.dev> <78868.rc373125533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78868#discussion_r374275497
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastdtw/default.nix b/pkgs/development/python-modules/fastdtw/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  nativeBuildInputs = [
> +    cython
> +    numpy
> +  ];
> +
> +  # Pypi's tarball doesn't contain tests
> +  doCheck = false;
> +  pythonImportsCheck = [ "fastdtw.fastdtw" ];

python is trying to import the packages from the local directory. just move into the tests directory before running the tests
