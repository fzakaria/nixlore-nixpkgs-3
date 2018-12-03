From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.testfixtures: 6.2.0 -> 6.3.0
Date: Mon, 03 Dec 2018 10:13:09 +0000
Message-ID: <51430.rc238208498@nixpkgs.nixlore.dev>
In-Reply-To: <51430.patch.ae32c1e4361b@nixpkgs.nixlore.dev>
References: <51430@nixpkgs.nixlore.dev> <51430.patch.ae32c1e4361b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51430#discussion_r238208498
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/testfixtures/default.nix b/pkgs/development/python-modules/testfixtures/default.nix
> @@ -1,23 +1,32 @@
> [...]
> -    pytest --ignore=testfixtures/tests/test_django testfixtures/tests
> +    pytest -W ignore::DeprecationWarning --ignore=testfixtures/tests/test_django testfixtures/tests
>    '';
>  
>    meta = with stdenv.lib; {
> -    homepage = "https://github.com/Simplistix/testfixtures";
> +    homepage = https://github.com/Simplistix/testfixtures;
> +    description = "TestFixtures is a collection of helpers and mock objects that are useful when writing unit tests or doc tests";

https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes
