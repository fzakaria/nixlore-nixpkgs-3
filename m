From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Orange Pi One - ARM install.
Date: Sun, 26 Nov 2017 17:17:43 +0000
Message-ID: <29569.c347023896@nixpkgs.nixlore.dev>
In-Reply-To: <29569@nixpkgs.nixlore.dev>
References: <29569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29569#issuecomment-347023896
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyone impatient that didn't update it themselves, 4.14 from megous' fork:
```nix
{ stdenv, hostPlatform, fetchurl, perl, buildLinux, fetchFromGitHub, ... } @ args:

import <nixpkgs/pkgs/os-specific/linux/kernel/generic.nix> (args // rec {
  version = "4.14.0";
  extraMeta.branch = "4.14";

  src = fetchFromGitHub {
    owner = "megous";
    repo = "linux";
    rev = "cb31337027aaf606dc77cd423dc54197bb5ed16c";
    sha256 = "123gl8gf98h0s7y9db6ygn6gflx2bpxc1l03xd6jlnc9ay2pkrca";
  };  

  kernelPatches = args.kernelPatches;

  features.iwlwifi = true;
  features.efiBootStub = false;
  features.needsCifsUtils = true;
  features.netfilterRPFilter = true;
} // (args.argsOverride or {}))
```
Ethernet works, haven't tested anything else.
