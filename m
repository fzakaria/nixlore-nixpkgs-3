From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.distributed: 1.15.1 -> 1.22.1
Date: Wed, 08 Aug 2018 20:42:56 +0000
Message-ID: <44657.rc208728784@nixpkgs.nixlore.dev>
In-Reply-To: <44657.rc208727233@nixpkgs.nixlore.dev>
References: <44657@nixpkgs.nixlore.dev> <44657.rc208727233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44657#discussion_r208728784
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-lz4/default.nix b/pkgs/development/python-modules/python-lz4/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "python-lz4";
> +    repo = "${pname}";
> +    rev = "v${version}";
> +    sha256 = "1vjfplj37jcw1mf8l810dv76dx0raia3ylgyfy7sfsb3g17brjq6";
> +  };
> +
> +  buildInputs = [ setuptools_scm pkgconfig ];

Maybe you didn't encounter `distutils.errors.DistutilsError: Could not find suitable distribution for Requirement.parse('pytest-runner')` because you have sandboxing turned off? You can turn it on with `nix build --option sandbox true` I think.
