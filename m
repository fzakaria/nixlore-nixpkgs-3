From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Initialize python pyviz stack and intake
Date: Sun, 24 Feb 2019 16:47:32 +0000
Message-ID: <56303.rc259629577@nixpkgs.nixlore.dev>
In-Reply-To: <56303.rc259628637@nixpkgs.nixlore.dev>
References: <56303@nixpkgs.nixlore.dev> <56303.rc259628637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56303#discussion_r259629577
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-snappy/default.nix b/pkgs/development/python-modules/python-snappy/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  version = "0.5.3";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "8a7f803f06083d4106d55387d2daa32c12b5e376c3616b0e2da8b8a87a27d74a";
> +  };
> +
> +  buildInputs = [ cffi snappy ];

I found a solution: a simple `rm -r snappy` before the tests does the trick because it makes `test_snappy.py` import the installed package instead of `./snappy`. Not sure if there's a way to prevent local imports.
