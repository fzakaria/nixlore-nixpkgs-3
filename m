From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] buildbot: Python 3 support and other improvements
Date: Sat, 01 Sep 2018 11:11:00 +0000
Message-ID: <45890.rc214510983@nixpkgs.nixlore.dev>
In-Reply-To: <45890.patch.1c3f7302faa5@nixpkgs.nixlore.dev>
References: <45890@nixpkgs.nixlore.dev> <45890.patch.1c3f7302faa5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45890#discussion_r214510983
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/autobahn/default.nix b/pkgs/development/python-modules/autobahn/default.nix
> @@ -12,14 +12,14 @@ buildPythonPackage rec {
> [...]
>    propagatedBuildInputs = [ six twisted zope_interface txaio ] ++
>      (stdenv.lib.optional isPy33 asyncio) ++
>      (stdenv.lib.optionals (!isPy3k) [ trollius futures ]);
>  
> +  # Upstream claim python2 support, but tests require pytest-asyncio which
> +  # is python3 only. Therefore, tests are skipped for python2.
> +  doCheck = isPy3k;
> +  checkInputs = [ unittest2 mock pytest pytest-asyncio ];

The tests do definitely support python2: https://github.com/crossbario/autobahn-python/blob/master/tox.ini.
