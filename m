From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fail to build scikit-learn. tests fail.
Date: Fri, 01 Jun 2018 08:18:28 +0000
Message-ID: <35436.c393804971@nixpkgs.nixlore.dev>
In-Reply-To: <35436@nixpkgs.nixlore.dev>
References: <35436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35436#issuecomment-393804971
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe try something like this:
```nix
with import <nixpkgs> {};

let
  packageOverrides = self: super: {
    scikitlearn = super.scikitlearn.overridePythonAttrs (oldAttrs: { checkPhase = "true"; });
  };
  pythonPackages = (pkgs.python36.override {inherit packageOverrides;}).withPackages (ps: [ps.imbalanced-learn]);

in
  pythonPackages.env  # env is for a nix-shell
```
Ref: https://nixos.org/nixpkgs/manual/#how-to-override-a-python-package
