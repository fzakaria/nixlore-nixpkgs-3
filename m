From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] numpy/scipy/sqlalchemy: allow defaultversions to be configured
Date: Fri, 22 Apr 2016 10:16:24 +0000
Message-ID: <14833.c213368196@nixpkgs.nixlore.dev>
In-Reply-To: <14833@nixpkgs.nixlore.dev>
References: <14833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14833#issuecomment-213368196
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about this one:
```
with import <nixpkgs> {};
with pkgs;

(let
  newpkgs = pkgs.overridePackages(self: super: rec {
    python35Packages = lib.overrideExisting super.python35Packages { numpy = super.python35Packages.numpy_1_10;};
  });
in newpkgs.python35.buildEnv.override {
  extraLibs = with newpkgs.python35Packages; [ numpy  ];
}).env
```
```
$ nix-shell --run "python3 -c 'import numpy; print(numpy.__version__)'"
1.10.4
```
