From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.tensorflow build is broken on master
Date: Tue, 05 Nov 2019 07:56:08 +0000
Message-ID: <71578.c549705739@nixpkgs.nixlore.dev>
In-Reply-To: <71578@nixpkgs.nixlore.dev>
References: <71578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71578#issuecomment-549705739
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following also worked for me in `.config/nixpkgs/overlays/python.nix`:
```
self: super:
let
    bazelSrc = super.pkgs.fetchFromGitHub {
      owner  = "nixos";
      repo   = "nixpkgs";
      # rev    = "7e5b2e74b7ee31e26fb3ced45ef74758d682505a";
      rev = "b8ab4451b53e3f8282ff3cbd8dde763e8b5e1d28";
      #sha256 = "0afsy1pfcy9bhhq1cw5268p3ghiijx0xlj68v1g1yym8gcpi8000";
      sha256 = "0cw3ff9n0zfc1k11sp8cm12g6b7x90yl23llhp8b78017x8lq71p";
    };
    oldPkgs = import bazelSrc {};
    oldBuildBazelPackage = oldPkgs.buildBazelPackage;

  in
  {
  pythonOverrides = python-self: python-super: {
    tensorflow = python-super.tensorflow.override { cudaSupport = true; buildBazelPackage = oldBuildBazelPackage; };
  python37 = super.python37.override {packageOverrides = self.pythonOverrides;};
  };
```
