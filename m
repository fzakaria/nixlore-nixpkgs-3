From: "aavogt" <aavogt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] let generate-cran-packages.R complete without needing to download the whole CRAN
Date: Thu, 26 Feb 2015 15:58:27 +0000
Message-ID: <6566.c76203502@nixpkgs.nixlore.dev>
In-Reply-To: <6566@nixpkgs.nixlore.dev>
References: <6566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6566#issuecomment-76203502
X-GitHub-Login: aavogt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my system  `nix-env -qaP -A rPackages` says: `error: attribute ‘rPackages’ in selection path ‘rPackages’ not found`

But in my config.nix I build a fair number of packages from there.

```
    myREnv = pkgs.rWrapper.override {
      packages = with pkgs.rPackages; [
akima AlgDesign crs data_table directlabels knitr flexmix
            gdata ggdendro ggmap dplyr ggplot2 scam deSolve
            plyr polynom reshape2
            lattice lpSolve lpSolveAPI
            rootSolve phreeqc ] ;};
```

I can replicate that MASS-7.3-39 checksum change travis found.
