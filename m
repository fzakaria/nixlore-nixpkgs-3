From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] numpy/scipy/sqlalchemy: allow defaultversions to be configured
Date: Fri, 22 Apr 2016 17:09:14 +0000
Message-ID: <14833.c213515514@nixpkgs.nixlore.dev>
In-Reply-To: <14833@nixpkgs.nixlore.dev>
References: <14833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14833#issuecomment-213515514
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah that works; my personal solution was along the lines of:

``` nix
{
  pkgs = let
      nixpkgs = import pkgsPath {};
    in
    nixpkgs.overridePackages(self: super: rec {
      python27Packages = let
        overrides = {
          numpy = python27Packages.numpy_1_9;
          scipy = python27Packages.scipy_0_16;
          sqlalchemy = python27Packages.sqlalchemy_1_0;
        };
      in super.python27Packages.override {
        self = python27Packages // overrides;
      } // overrides;
      python34Packages = let
        overrides = {
          numpy = python34Packages.numpy_1_9;
          scipy = python34Packages.scipy_0_16;
          sqlalchemy = python34Packages.sqlalchemy_1_0;
        };
      in super.python34Packages.override {
        self = python34Packages // overrides;
      } // overrides;
    });
}
```

I mean, let's be honest.... that's super gross. That said, I suppose it might be preferable to adding some specific code for setting versions of just three packages. So, I'm good with that.

Honestly I'm curious why numpy 1.9 and sqlalchemy 9 were removed in the first place. Both of them used to be in nixpkgs, and in the case of sqlalchemy 9, we have still retained two earlier versions (7 and 8), but are skipping 9 for some reason...? :confused: 

I'm fine listing myself as a maintainer, although I have almost no knowledge of sqlalchemy; it's just something I've needed to get a few packages to build.
