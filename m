From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.rbtools: fix tests
Date: Mon, 11 Mar 2019 07:55:45 +0000
Message-ID: <57258.rc264118115@nixpkgs.nixlore.dev>
In-Reply-To: <57258.rc264066210@nixpkgs.nixlore.dev>
References: <57258@nixpkgs.nixlore.dev> <57258.rc264066210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57258#discussion_r264118115
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rbtools/default.nix b/pkgs/development/python-modules/rbtools/default.nix
> @@ -16,10 +16,10 @@ buildPythonPackage rec {
> [...]
>    };
>  
> -  buildInputs = [ nose ];
> +  checkInputs = [ nose ];
>    propagatedBuildInputs = [ six ];
>  
> -  checkPhase = "nosetests";
> +  checkPhase = "LC_ALL=C nosetests";

A test failed without it:

```
running install tests
..........E..........................SSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSS.................SSSSSSSSSSSSSSSSSSS...............
======================================================================
ERROR: Testing the cache with the Expires header in the future
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/RBTools-0.7.2/rbtools/api/tests.py", line 782, in test_expires_header_future
    locale.resetlocale(locale.LC_TIME)
  File "/nix/store/ih03q5vi6kj278l4jk4kh41lqyagzzdi-python-2.7.15/lib/python2.7/locale.py", line 591, in resetlocale
    _setlocale(category, _build_localename(getdefaultlocale()))
Error: unsupported locale setting
```

When I run it with "LC_ALL=C.UTF-8 nosetests" it fails, with LC_ALL=C it doesn't. I have no idea why.
