From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Slow rstudio build
Date: Mon, 05 Feb 2018 03:49:00 +0000
Message-ID: <34606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34606
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @ehmry

It seems to me that even though enableParallelBuild is set to true for rstudio, At least for the rstudio-core component it still only seems to build on one cpu core?

I'm building it with this subexpression that I pass to buildInputs:
```
rstudio =
    let
        config = { packageOverrides = pkgs: { rstudio = pkgs.libsForQt5.callPackage <unstable/pkgs/applications/editors/rstudio> { boost = nixos.boost163; };};};
    in
        #cannibalizing the call from all-packages to mix versions
        (import <nixos> { inherit config; }).callPackage <unstable/pkgs/development/r-modules/wrapper-rstudio.nix> {
           packages = rpackages;
           recommendedPackages = with pkgs.rPackages; [ boot class cluster codetools foreign KernSmooth lattice MASS Matrix mgcv nlme nnet rpart spatial survival ];
           };
```
Unstable is head, nixos is 17.09 .

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34606
