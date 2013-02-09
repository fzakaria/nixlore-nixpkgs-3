From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Per package CPU optimized CFLAGS
Date: Sat, 09 Feb 2013 00:59:35 +0000
Message-ID: <305.c13323114@nixpkgs.nixlore.dev>
In-Reply-To: <305@nixpkgs.nixlore.dev>
References: <305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305#issuecomment-13323114
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An example config.nix that should work with stdenv-updates (in principle, I haven't tested):

```
let
  extraCflagsFun = pkgs: import (pkgs.runCommand "cflags" {
    preferLocalBuild = true;
    __noChroot = true;
    hashChangingValue = builtins.readFile /some/system-dependent-file-that-doesn't-have-size-0 or builtins.currentTime;
  } ''
    mkdir $out
    echo "" | gcc -O3 -march=native -mtune=native -v -E - 2>&1 |grep cc1 |sed -r 's/.*? - -(.*)$/-\1/' > $out/flags
    echo "builtins.readFile ./flags" > $out/default.nix
  '';

  optimizePackageFun = pkgs: pkg: pkgs.lib.overrideDerivation pkg (attrs: {
    NIX_CFLAGS_COMPILE = "${attrs.NIX_CFLAGS_COMPILE or ""} ${extraCflagsFun pkgs};
  });
in {
  packageOverrides = pkgs:
    let
      optimizePackage = optimizePackageFun pkgs;
    in {
      # This one doesn't override the real package, so anything that depends on vim gets
      # an unoptimized version
      customVim = optimizePackage pkgs.vim;

      # Super-fast command line history for everyone!
      readline = optimizePackage pkgs.readline;
    };
}
```
