From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Tue, 22 Jan 2019 15:25:16 +0000
Message-ID: <54425.rc249827295@nixpkgs.nixlore.dev>
In-Reply-To: <54425.rc249664754@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev> <54425.rc249664754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r249827295
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pgpy/default.nix b/pkgs/development/python-modules/pgpy/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  checkInputs = [
> +    flake8
> +    pytest
> +    pytestcov
> +  ];
> +
> +  # Exclude test in root directory from 5 years ago, test_load_asc_bench.py
> +  # Has progressbar dependency that doesn't look like even supports Python 3.x

That error should be reported upstream if it has not been fixed yet.

To fix the progressbar2 build, I have pushed 667230441802bcbf278eaf928df28643fbb91ee2 to master.
