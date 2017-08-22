From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Tue, 22 Aug 2017 15:32:56 +0000
Message-ID: <26805.c324064155@nixpkgs.nixlore.dev>
In-Reply-To: <26805@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#issuecomment-324064155
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not quite sure what you are asking, but I think the answer is in pkgs/stdenv/generic/make-derivation.nix along with pkgs/top-level/splice.nix. See how they work together to get the correct version of each dep.

i am asking for the user input of `crossSystem` that gets used in the bootstrap phase of the `stdenv/cross/default.nix` bootStages:
```nix
  (buildPackages: {
    inherit config overlays;
    selfBuild = false;
    stdenv = buildPackages.makeStdenvCross {
      inherit (buildPackages) stdenv;
      buildPlatform = localSystem;
      hostPlatform = crossSystem;
      targetPlatform = crossSystem;
      cc = if crossSystem.useiOSCross or false
           then buildPackages.darwin.ios-cross
           else buildPackages.gccCrossStageFinal;
    };
  })
```
If the user defines his own default.nix like this:
```nix
let
  targetSystem = rec {
    config = "x86_64-linux-gnu";
    arch = "x86_64";
    withTLS = true;
    libc = "glibc";
    platform = (with buildPkgs.lib.systems.platforms; pc64 // { kernelMajor = "2.6"; });
    openssl.system = "linux-generic64";
    isDarwin = false;
    isWindows = false;
    isCygwin = false;
    isLinux = true;
  };

  buildPkgs = import ../nixpkgs {};

  targetPkgs = import ../nixpkgs {
    crossSystem = targetSystem;
  };
in
targetPkgs.hello
```
then he gets the same platform for host and target. How is this handled by the deps-Variables you mentioned?
