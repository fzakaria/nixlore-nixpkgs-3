From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.bjoern: fix test result checking
Date: Sun, 26 May 2019 13:59:28 +0000
Message-ID: <62055.rc287599182@nixpkgs.nixlore.dev>
In-Reply-To: <62055.patch.096ba17da7ca@nixpkgs.nixlore.dev>
References: <62055@nixpkgs.nixlore.dev> <62055.patch.096ba17da7ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62055#discussion_r287599182
X-GitHub-Login: marsam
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

IMHO, this should be handled upstream. Currently it just print the message https://github.com/jonashaag/bjoern/blob/3.0.0/tests/test_wsgi_compliance.py#L39-L45
