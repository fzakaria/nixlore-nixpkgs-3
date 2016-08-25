From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] django_raster: 0.2 -> 0.3
Date: Thu, 25 Aug 2016 13:46:36 +0000
Message-ID: <17963.c242391979@nixpkgs.nixlore.dev>
In-Reply-To: <17963@nixpkgs.nixlore.dev>
References: <17963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17963#issuecomment-242391979
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

``` bash
$ nix-build -A python35Packages.gdal
/nix/store/piainwikcwfklmm6xn5r6mxwvrv82ylh-python3.5-gdal-2.1.1
```

With the following

``` nix
  gdal = (pkgs.gdal.override {
    pythonPackages = self;
  }).overrideDerivation (oldAttrs: {
    name = "${python.libPrefix}-" + oldAttrs.name;
  });
```

I have

``` bash
$ nix-build -A python35Packages.gdal
/nix/store/piainwikcwfklmm6xn5r6mxwvrv82ylh-python3.5-gdal-2.1.1
```

so basically, both seem to be equivalent. I have no preference for one or the other solution.
