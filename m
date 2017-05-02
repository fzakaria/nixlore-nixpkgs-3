From: "joelthompson" <joelthompson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Update pythonPackages.channels and dependencies
Date: Tue, 02 May 2017 20:49:59 +0000
Message-ID: <25243.rc114421614@nixpkgs.nixlore.dev>
In-Reply-To: <25243.rc114388170@nixpkgs.nixlore.dev>
References: <25243@nixpkgs.nixlore.dev> <25243.rc114388170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25243#discussion_r114421614
X-GitHub-Login: joelthompson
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

I'm not that familiar with asyncio, but the upstream package uses trollius, which claims to be a backport of asyncio. Wouldn't that work here?
