From: "andsild" <andsild@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vint: init at 0.3.11
Date: Mon, 13 Feb 2017 20:48:29 +0000
Message-ID: <22497.rc100894214@nixpkgs.nixlore.dev>
In-Reply-To: <22497.rc100888691@nixpkgs.nixlore.dev>
References: <22497@nixpkgs.nixlore.dev> <22497.rc100888691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22497#discussion_r100894214
X-GitHub-Login: andsild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vim-vint/default.nix b/pkgs/development/tools/vim-vint/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  # OSX keeps getting error: `Download error on https://pypi.python.org/simple/coverage: [SSL: CERTIFICATE_VERIFY_FAILED] certificate verify failed (_ssl.c:720) -- Some packages may not be found!`
> +  # To amend this, we use nix for the packages (instead of letting setup.py fetch them).
> +  # Vim-vint's test-requirements.txt is hardcoded with specific package versions, which results in errors, so we patch it
> +  patchPhase = stdenv.lib.optionalString stdenv.isDarwin ''
> +    substituteInPlace setup.py --replace "load_requires_from_file('test-requirements.txt')" "[]"
> +    '';
> +  buildInputs = with python3Packages; stdenv.lib.optionals stdenv.isDarwin [ coverage pytest pytestcov ];

I had it off for all, but in travis the [OSX tests failed](https://travis-ci.org/NixOS/nixpkgs/builds/200632646).

I can remove the stdenv.lib.optionalString _anyway_, since the linux builds also should run the tests using the libraries.

Thanks for the feedback, I'll look into all the comments.
