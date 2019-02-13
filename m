From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages.aplpy: init at 2.0.3
Date: Wed, 13 Feb 2019 15:59:55 +0000
Message-ID: <55711.rc256462599@nixpkgs.nixlore.dev>
In-Reply-To: <55711.rc256454076@nixpkgs.nixlore.dev>
References: <55711@nixpkgs.nixlore.dev> <55711.rc256454076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55711#discussion_r256462599
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aplpy/default.nix b/pkgs/development/python-modules/aplpy/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +, reproject
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "aplpy";
> +  version = "2.0rc2";
> +
> +  doCheck = false; # the tests requires several pytest plugins that are not in nixpkgs

Of course, the optimal thing to do would packaging the dependencies which should not be too difficult.
