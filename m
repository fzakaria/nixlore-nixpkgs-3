From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] papis: init at 0.5.2 + dependencies
Date: Sat, 10 Feb 2018 08:10:38 +0000
Message-ID: <34761.rc167392594@nixpkgs.nixlore.dev>
In-Reply-To: <34761.patch.c00d76cc2910@nixpkgs.nixlore.dev>
References: <34761@nixpkgs.nixlore.dev> <34761.patch.c00d76cc2910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34761#discussion_r167392594
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylibgen/default.nix b/pkgs/development/python-modules/pylibgen/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +
> +  disabled = !isPy3k;
> +
> +  propagatedBuildInputs = [ requests ];
> +
> +  # It's not using unittest
> +  checkPhase = "python tests/test_pylibgen.py -c 'test_api_endpoints()'";

`${python.interpreter}` instead of `python`
