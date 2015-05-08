From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clang 3.6 build fails during configuration when using gcc 5.1 stdenv
Date: Fri, 08 May 2015 14:02:15 +0000
Message-ID: <7737.c100241070@nixpkgs.nixlore.dev>
In-Reply-To: <7737@nixpkgs.nixlore.dev>
References: <7737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7737#issuecomment-100241070
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to successfully build clang on master with gcc 5.1.Tested by adding this to all-packages.nix:

``` nix
llvmPackages_gcc51_36 = import ../development/compilers/llvm/3.6 {
  stdenv = overrideCC stdenv gcc5;
  inherit pkgs newScope fetchurl isl wrapCC;
  inherit (stdenvAdapters) overrideCC;
};
```
