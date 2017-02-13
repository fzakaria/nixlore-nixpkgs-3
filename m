From: "andsild" <andsild@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vint: init at 0.3.11
Date: Mon, 13 Feb 2017 23:44:57 +0000
Message-ID: <22497.rc100928240@nixpkgs.nixlore.dev>
In-Reply-To: <22497.rc100888691@nixpkgs.nixlore.dev>
References: <22497@nixpkgs.nixlore.dev> <22497.rc100888691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22497#discussion_r100928240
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

An even better solution: realize that the pypi version of this pacakge (vim-vint) doesn't ship with tests, so I can just skip the buildinputs anyway, for as long as I do the patchPhase. Waiting for travis to verify that it still works...

I'm not sure, is it better to get this version of vim-vint from [github](https://github.com/Kuniwak/vint/releases), where they ship with a test folder containing unit tests?
