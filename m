From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mrbob: fix build
Date: Fri, 30 Mar 2018 15:31:54 +0000
Message-ID: <37950.rc178312515@nixpkgs.nixlore.dev>
In-Reply-To: <37950.patch.9215e03e17e1@nixpkgs.nixlore.dev>
References: <37950@nixpkgs.nixlore.dev> <37950.patch.9215e03e17e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37950#discussion_r178312515
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mrbob/default.nix b/pkgs/development/python-modules/mrbob/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    LC_ALL="en_US.UTF-8" nosetests
> +  '';
> +
> +  propagatedBuildInputs = [ argparse jinja2 six ]
> +    ++ (lib.optionals isPy26 [ importlib ordereddict ]);
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/domenkozar/mr.bob.git;

Drop the `.git` suffix here.
