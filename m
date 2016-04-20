From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] numpy/scipy/sqlalchemy: allow defaultversions to be configured
Date: Wed, 20 Apr 2016 05:53:25 +0000
Message-ID: <14833.c212271505@nixpkgs.nixlore.dev>
In-Reply-To: <14833@nixpkgs.nixlore.dev>
References: <14833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14833#issuecomment-212271505
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is possible to set the version with `overridePackages`, its just a bit verbose:

```
newpkgs = pkgs.overridePackages(self: super: rec {
  python35Packages = super.python35Packages.override {
    self = python35Packages // { scipy = python35Packages.scipy_0_16;};
```

https://hydra.nixos.org/build/34655146/download/1/nixpkgs/manual.html#how-to-override-a-python-package
