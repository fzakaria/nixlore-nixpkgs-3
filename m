From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [ZHF] pythonPackages.reproject: fix tests
Date: Tue, 25 Feb 2020 17:08:17 +0000
Message-ID: <81037.rc384006797@nixpkgs.nixlore.dev>
In-Reply-To: <81037@nixpkgs.nixlore.dev>
References: <81037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81037#discussion_r384006797
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/reproject/conftest.patch b/pkgs/development/python-modules/reproject/conftest.patch
> @@ -0,0 +1,18 @@
> [...]
> +-del PYTEST_HEADER_MODULES['h5py']
> +-del PYTEST_HEADER_MODULES['Matplotlib']
> +-
> ++try:
> ++    del PYTEST_HEADER_MODULES['h5py']
> ++    del PYTEST_HEADER_MODULES['Matplotlib']
> ++except KeyError:
> ++    pass

Looks similar to https://github.com/astropy/photutils/blob/master/photutils/conftest.py, so, perhaps, this can be submitted upstream?
