From: "arnoldfarkas" <arnoldfarkas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pydruid: init at 0.5.8
Date: Wed, 19 Feb 2020 10:47:51 +0000
Message-ID: <80345.rc381214822@nixpkgs.nixlore.dev>
In-Reply-To: <80345.rc380419176@nixpkgs.nixlore.dev>
References: <80345@nixpkgs.nixlore.dev> <80345.rc380419176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80345#discussion_r381214822
X-GitHub-Login: arnoldfarkas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydruid/default.nix b/pkgs/development/python-modules/pydruid/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    # timestamp is added to the end of the list, and dict keeps keys in insertion order
> +    substituteInPlace tests/test_query.py --replace  \
> +      "def expected_results_csv_reader():" "
> +    EXPECTED_RESULTS_PANDAS = list(map(lambda x: dict(list(x.items())[1:] + [list(x.items())[0]]), EXPECTED_RESULTS_PANDAS))
> +    def expected_results_csv_reader():"
> +  '';
> + 
> +  propagatedBuildInputs = [ pandas prompt_toolkit pycurl pygments requests six sqlalchemy tabulate tornado ];

sure, is there a limit somewhere? (it fits to half screen for me so, below 120 characters - what is the standard max line width before wrapping?)
