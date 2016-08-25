From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] django_raster: 0.2 -> 0.3
Date: Thu, 25 Aug 2016 13:20:38 +0000
Message-ID: <17963.c242383096@nixpkgs.nixlore.dev>
In-Reply-To: <17963@nixpkgs.nixlore.dev>
References: <17963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17963#issuecomment-242383096
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I have updated the gdal derivation with:

``` nix
  gdal = (pkgs.gdal.overrideDerivation (oldattrs: {
    name = "${python.libPrefix}-" + oldattrs.name;
  })).override {
    pythonPackages = self;
  };
```

Is that OK for you ?
