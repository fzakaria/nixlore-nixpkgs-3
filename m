From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Thu, 07 Nov 2019 00:06:03 +0000
Message-ID: <61253.c550558133@nixpkgs.nixlore.dev>
In-Reply-To: <61253@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#issuecomment-550558133
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had to bump to 2.1.3 to support scipy 1.2, but this adds imgaug dependency, which means this is now blocked until https://github.com/NixOS/nixpkgs/pull/67494. 

I can successfully run the example notebooks using `export NIXPKGS_ALLOW_BROKEN=1 && nix-shell -I nixpkgs=/home/tyler/code/nixpkgs -p 'python37.withPackages (ps: with ps; [ deeplabcut jupyter ])'`

I used the following overlay:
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
    /* aws-sam-translator = python-super.callPackage /Computer/packages/aws-sam-translator.nix { }; */
    imgaug = python-super.imgaug.overrideAttrs (_: { doCheck = false;}); # hack until upstream fix
    tensorflow = python-super.tensorflow.override {
      cudaSupport = true;
      buildBazelPackage = oldBuildBazelPackage;
      cudatoolkit = self.cudatoolkit;
      cudnn = self.cudnn;
    };
  };

  python37 = super.python37.override {packageOverrides = self.pythonOverrides;};
  opencv3 = super.opencv3.override {
    enableCuda = true;
    enableFfmpeg = true;
    enablePython = true;
  };
}

```

Edit: nvm does not fully function. My kernel crashes anytime I try to start training. Might wait on this until TF / imgaug is fixed
