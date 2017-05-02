From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Update pythonPackages.channels and dependencies
Date: Tue, 02 May 2017 21:20:00 +0000
Message-ID: <25243.rc114428157@nixpkgs.nixlore.dev>
In-Reply-To: <25243.rc114388170@nixpkgs.nixlore.dev>
References: <25243@nixpkgs.nixlore.dev> <25243.rc114388170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25243#discussion_r114428157
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/autobahn/default.nix b/pkgs/development/python-modules/autobahn/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    url = "mirror://pypi/a/${pname}/${name}.tar.gz";
> +    sha256 = "1alp71plqnrak5nm2vn9mmkxayjb081c1kihqwf60wdpvv0w7y14";
> +  };
> +
> +  buildInputs = [ unittest2 mock pytest trollius pytest-asyncio ];
> +  propagatedBuildInputs = [ six twisted txaio ];
> +
> +  disabled = !isPy3k;

Yes, but tests will run `pytest-asyncio`, which contains code with python2 incompatible syntax (and incompatible language anyway). This is different from runtime dependencies needed to run `autobahn`. It might well work with python2 install but we cannot check it with the provided test suite.

I am updating to the recent release of autobahn and fix runtime dependencies.
