From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesa: restore OpenCL support.
Date: Wed, 01 Sep 2021 13:48:55 +0000
Message-ID: <82729.c910303664@nixpkgs.nixlore.dev>
In-Reply-To: <82729@nixpkgs.nixlore.dev>
References: <82729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82729#issuecomment-910303664
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased the PR (and the included patch against mesa) onto the latest master and added a switch for making OpenCL support optional (as @rnhmjoj suggested): https://github.com/sbruder/nixpkgs/commits/mesa-opencl and tested the PR [cherry-picked onto 21.05](https://github.com/sbruder/nixpkgs/commits/mesa-opencl-21.05) with the following config:
```nix
{ pkgs, ... }:
{
  hardware.opengl =
    let
      pkgsMesaClover = import
        (pkgs.fetchFromGitHub {
          owner = "sbruder";
          repo = "nixpkgs";
          rev = "41d33334ec2d07da8f5bd0f3749949241c42266b";
          sha256 = "sha256-sA/kwZ8kXuRC/sLjja2ISpyTnlEwZjifyYeiz9hFWRE=";
        })
        { inherit (pkgs) system; };
    in
    {
      package = pkgsMesaClover.mesa-opencl.drivers;
      extraPackages = [
        pkgsMesaClover.mesa-opencl
      ];
    };
}
```

After a rebuild `clinfo` detects my RX 480 ([gist with the output of clinfo and comparison to its output with ROCm](https://gist.github.com/sbruder/8df49af6362b6979205a0f18dac923c7)), though it only shows support for OpenCL 1.1, not 1.2 [as it should support](https://www.phoronix.com/scan.php?page=news_item&px=Mesa-20.3-OpenCL-1.2-Clover) (though I don’t know if upstream does not support it on my hardware or if this is due to how nixpkgs packages it).

Some programs that work include @athas’ rot13 example, hashcat (with `--force`) and waifu2x-converter-cpp. Others that don’t work include Blender (which is a [known problem](https://blender.stackexchange.com/q/221683) and [Blender will drop OpenCL support in the near future](https://blender.stackexchange.com/a/221710)) and the NNEDI3CL VapourSynth plugin (fails with `Boost.Compute: kernel compilation failed (-43)`).

Besides that, some programs that do work show warnings like this, which probably are not problematic, but seems like it’s not fully working yet:
```
'+fp32-denormals' is not a recognized feature for this target (ignoring feature)
'+fp64-fp16-denormals' is not a recognized feature for this target (ignoring feature)
'+fp32-denormals' is not a recognized feature for this target (ignoring feature)
'+fp64-fp16-denormals' is not a recognized feature for this target (ignoring feature)
'+fp32-denormals' is not a recognized feature for this target (ignoring feature)
'+fp64-fp16-denormals' is not a recognized feature for this target (ignoring feature)
'+fp32-denormals' is not a recognized feature for this target (ignoring feature)
'+fp64-fp16-denormals' is not a recognized feature for this target (ignoring feature)
```
