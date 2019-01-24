From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Thu, 24 Jan 2019 13:53:11 +0000
Message-ID: <54425.rc250612557@nixpkgs.nixlore.dev>
In-Reply-To: <54425.rc250536562@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev> <54425.rc250536562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r250612557
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/weasyprint/default.nix b/pkgs/development/python-modules/weasyprint/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +    rm weasyprint/tests/test_{api,pdf,unicode}.py
> +    rm weasyprint/tests/test_layout/test_inline.py
> +  '';
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/weasyprint \
> +      --set LD_LIBRARY_PATH $LD_LIBRARY_PATH

If you're at it, yes, fonconfig should be patched in as well.

There's no value in running flake8 tests and you can hence safely disable them. However, that might be more work than just adding an exception for the respective lines. See http://flake8.pycqa.org/en/3.1.1/user/ignoring-errors.html#in-line-ignoring-errors.
