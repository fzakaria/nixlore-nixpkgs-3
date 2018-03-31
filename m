From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.imbalanced-learn: 0.3.2 -> 0.3.3, fix build
Date: Sat, 31 Mar 2018 22:02:30 +0000
Message-ID: <38245.rc178443147@nixpkgs.nixlore.dev>
In-Reply-To: <38245.patch.6b2bc4b5d195@nixpkgs.nixlore.dev>
References: <38245@nixpkgs.nixlore.dev> <38245.patch.6b2bc4b5d195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38245#discussion_r178443147
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imbalanced-learn/default.nix b/pkgs/development/python-modules/imbalanced-learn/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +    src = fetchPypi {
> +      inherit pname version;
> +      sha256 = "1r5js9kw6rvmfvxxkfjlcxv5xn5h19qvg7d41byilxwq9kd515g4";
> +    };
> +
> +    preConfigure = ''
> +      export HOME=$PWD

Is this needed for anything other than the tests? If not, it belongs into `checkPhase`.
