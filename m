From: "573" <573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VCV Rack build broken
Date: Wed, 23 Oct 2019 21:17:37 +0000
Message-ID: <71189.c545640553@nixpkgs.nixlore.dev>
In-Reply-To: <71189@nixpkgs.nixlore.dev>
References: <71189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71189#issuecomment-545640553
X-GitHub-Login: 573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried to test #71233 with the following shell-script:

    #!/bin/sh
    nix-shell 'let pkgs = (import <nixpkgs> {config = {allowUnfree = true;};}); in with pkgs; vcv-rack.overrideAttrs (sup: { src = (import (builtins.fetchTarball "https://github.com/Moredread/nixpkgs/archive/66eb70321a05c0584bb1b55dcdbe5e3a1f3d24b6.tar.gz") {}).vcv-rack.src;})' -p vcv-rack

Log:

> these derivations will be built:
  /nix/store/izfyjp8rc25vhfk0mbpkqahij2q80m21-source.drv
  /nix/store/7w8pyg3wsjmw39gzwzkqd3g1vs9pdv9m-VCV-Rack-1.1.5.drv
  /nix/store/k46sgz00d0qb9wjpirbd8sypb8wnipfv-VCV-Rack-1.1.5.drv
building '/nix/store/k46sgz00d0qb9wjpirbd8sypb8wnipfv-VCV-Rack-1.1.5.drv'...
unpacking sources
unpacking source archive /nix/store/k3jmij285haqg37ww41yxjrm97a7phgh-source
source root is source
patching sources
cp: missing destination file operand after 'dep/include'
Try 'cp --help' for more information.
builder for '/nix/store/k46sgz00d0qb9wjpirbd8sypb8wnipfv-VCV-Rack-1.1.5.drv' failed with exit code 1
error: build of '/nix/store/7w8pyg3wsjmw39gzwzkqd3g1vs9pdv9m-VCV-Rack-1.1.5.drv', '/nix/store/k46sgz00d0qb9wjpirbd8sypb8wnipfv-VCV-Rack-1.1.5.drv' failed
