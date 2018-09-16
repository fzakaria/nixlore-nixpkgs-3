From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] misc pkgs: Darwin -> Linux cross compilation
Date: Sun, 16 Sep 2018 09:42:35 +0000
Message-ID: <46534.c421733236@nixpkgs.nixlore.dev>
In-Reply-To: <46534@nixpkgs.nixlore.dev>
References: <46534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46534#issuecomment-421733236
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I created the following package set for our mac build machine at our company. I suppose if these set build and the `RPATH` issue is solved then we can build docker base images:
```nix
{
  systemNixpkgs ? import <nixpkgs> {}

, # Nixpkgs repository with patches for cross-compilation
  nixpkgs ? (systemNixpkgs.fetchFromGitHub {
    owner = "obsidiansystems";
    repo = "nixpkgs";
    rev =  "54047e59361298f0f8672a3eb26edaabb4f2ee02"; # PR-46534
    sha256 = "0q28mx66fgghpzh2n990ssbdn104kzqyxlqak9rd6x20xvgjkm9d";
  })

, # The platforms *from* which we cross compile.
  supportedSystems ?  [ "x86_64-darwin" ]

, # The plattform *for which* we cross compile.
  crossSystem ? {
    config   = "x86_64-linux-gnu";
    arch     = "x86_64";
    platform = (with systemNixpkgs.lib.systems.platforms; pc64 // { kernelMajor = "2.6"; });
  }

, # Strip most of attributes when evaluating to spare memory usage
  scrubJobs ? true
}:

with import (nixpkgs + "/pkgs/top-level/release-lib.nix") { inherit supportedSystems scrubJobs; };

let
  packageSet = {
    hello       = all;
    jdk8        = all;
    nodejs-8_x  = all;
    nodejs-10_x = all;
  };
in

(mapTestOnCross crossSystem packageSet)
```
The builds are still in progress, so stay tuned...
