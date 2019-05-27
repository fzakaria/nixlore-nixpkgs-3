From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.bjoern: fix test result checking
Date: Mon, 27 May 2019 11:32:58 +0000
Message-ID: <62055.rc287754626@nixpkgs.nixlore.dev>
In-Reply-To: <62055.rc287599182@nixpkgs.nixlore.dev>
References: <62055@nixpkgs.nixlore.dev> <62055.rc287599182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62055#discussion_r287754626
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bjoern/default.nix b/pkgs/development/python-modules/bjoern/default.nix
> @@ -13,7 +13,8 @@ buildPythonPackage rec {
>  
>    checkPhase = ''
>      ${python.interpreter} tests/keep-alive-behaviour.py 2>/dev/null
> -    ${python.interpreter} tests/test_wsgi_compliance.py
> +  '' + stdenv.lib.optionalString isPy3k ''
> +    ${python.interpreter} tests/test_wsgi_compliance.py | (! grep -i "fail")

Absolutely (upstream issue https://github.com/jonashaag/bjoern/issues/158), but in the meantime the way we have the tests setup now, something breaking `test_wsgi_compliance.py` in a more serious way won't get picked up at all.
