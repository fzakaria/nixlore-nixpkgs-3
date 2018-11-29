From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross compilation: xxx-config binaries
Date: Thu, 29 Nov 2018 17:36:46 +0000
Message-ID: <51176.c442924582@nixpkgs.nixlore.dev>
In-Reply-To: <51176@nixpkgs.nixlore.dev>
References: <51176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51176#issuecomment-442924582
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least in pcre's case you can:

```
$ nix build -f channel:nixpkgs-unstable pkgsCross.aarch64-multiplatform.pcre.dev
$ ./result-dev/bin/pcre-config --prefix
```

Usually this is just a bash script. Sometimes it is a binary which makes things more complicated, but not impossible. Those packages will just need ```depsBuildBuild = [ stdenv.cc ];``` & will basically propagate build packages. This is why fc99c337edd29d9596379667063bc3a8f3cea5b3 doesn't work (yet - per-output disallowedReferences might make it possible).

> That's why I proposed a wrapper that takes buildPackages

This will mean that we rebuild buildPackages.pcre for every possible target and anything that depends on it. This could get expensive.

> And you cannot just replace -config binaries with pkg-config since they also contain application-specific data that we cannot replace.

I think in pcre's case at least, it is safe to use pkg-config. They support both here and lots of packages already do that. Otherwise, they aren't too hard to patch:

https://github.com/LORD-MicroStrain/meta-lord/blob/master/recipes-devtools/swig/swig/0001-configure-use-pkg-config-for-pcre-detection.patch
