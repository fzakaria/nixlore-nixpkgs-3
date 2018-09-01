From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] buildbot: Python 3 support and other improvements
Date: Sat, 01 Sep 2018 11:12:12 +0000
Message-ID: <45890.rc214511007@nixpkgs.nixlore.dev>
In-Reply-To: <45890.patch.1c3f7302faa5@nixpkgs.nixlore.dev>
References: <45890@nixpkgs.nixlore.dev> <45890.patch.1c3f7302faa5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45890#discussion_r214511007
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/autobahn/default.nix b/pkgs/development/python-modules/autobahn/default.nix
> @@ -12,14 +12,14 @@ buildPythonPackage rec {
> [...]
> -  # is pythn3 only. Therefore, tests are skipped for python2.
> -  doCheck = isPy3k;
> -  buildInputs = stdenv.lib.optionals isPy3k [ unittest2 mock pytest pytest-asyncio ];
>    propagatedBuildInputs = [ six twisted zope_interface txaio ] ++
>      (stdenv.lib.optional isPy33 asyncio) ++
>      (stdenv.lib.optionals (!isPy3k) [ trollius futures ]);
>  
> +  # Upstream claim python2 support, but tests require pytest-asyncio which

trollius 2 is needed for asyncio support
