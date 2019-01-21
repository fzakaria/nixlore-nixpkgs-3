From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.asciimatics: init at 1.10.0
Date: Mon, 21 Jan 2019 10:08:37 +0000
Message-ID: <54404.rc249388410@nixpkgs.nixlore.dev>
In-Reply-To: <54404.patch.37f663034491@nixpkgs.nixlore.dev>
References: <54404@nixpkgs.nixlore.dev> <54404.patch.37f663034491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54404#discussion_r249388410
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asciimatics/default.nix b/pkgs/development/python-modules/asciimatics/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +, nose
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "asciimatics";
> +  version = "1.10.0";
> +
> +  format = "wheel";

You should either ask upstream to distribute the source on PyPI or use `fetchFromGitHub`. We always prefer building from source if possible.
