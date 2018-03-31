From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.imbalanced-learn: 0.3.2 -> 0.3.3, fix build
Date: Sat, 31 Mar 2018 23:54:04 +0000
Message-ID: <38245.rc178444726@nixpkgs.nixlore.dev>
In-Reply-To: <38245.rc178443132@nixpkgs.nixlore.dev>
References: <38245@nixpkgs.nixlore.dev> <38245.rc178443132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38245#discussion_r178444726
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imbalanced-learn/default.nix b/pkgs/development/python-modules/imbalanced-learn/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    };
> +
> +    preConfigure = ''
> +      export HOME=$PWD
> +    '';
> +
> +    propagatedBuildInputs = [ scikitlearn ];
> +    buildInputs = [ pandas ];

Looking at the source code, it is optional and only used in a test utility. Without it, a number of tests are skipped. Moved to `checkInputs`.
