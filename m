From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Update pythonPackages.channels and dependencies
Date: Tue, 02 May 2017 20:37:50 +0000
Message-ID: <25243.rc114419021@nixpkgs.nixlore.dev>
In-Reply-To: <25243.rc114388170@nixpkgs.nixlore.dev>
References: <25243@nixpkgs.nixlore.dev> <25243.rc114388170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25243#discussion_r114419021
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

You are right, this is missplaced. This should be  in `pytest-asyncio` which is python3 only. But the problem will remain, tests cant pass for `autobahn` for `python2`. I have opened a PR to fix it and build autobahn for `python2` while skiping tests (#25460).
