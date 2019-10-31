From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.tensorflow build is broken on master
Date: Thu, 31 Oct 2019 00:57:10 +0000
Message-ID: <71578.c548172860@nixpkgs.nixlore.dev>
In-Reply-To: <71578@nixpkgs.nixlore.dev>
References: <71578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71578#issuecomment-548172860
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To throw a bone to those who are struggling:

shell.nix
```
let
  oldBazelPkgs = import (builtins.fetchTarball {
    name = "bazel-0.29-nixpkgs";
    url = https://github.com/nixos/nixpkgs/archive/b8ab4451b53e3f8282ff3cbd8dde763e8b5e1d28.tar.gz;
    # Hash obtained using `nix-prefetch-url --unpack <url>`
    sha256 = "0cw3ff9n0zfc1k11sp8cm12g6b7x90yl23llhp8b78017x8lq71p";
  }) {};
  bazelOverlay = self: super: {
    inherit (oldBazelPkgs) bazel bazel-buildtools bazel-deps bazel-remote bazel-watcher;
  };
  pkgs = import <nixpkgs> { overlays = [ bazelOverlay ];};
....
# rest of shell script
```
global overlay: (E.g ~/.config/nixpkgs/overlays/bazel.nix)
```
let
  oldBazelPkgs = import (builtins.fetchTarball {
    name = "bazel-0.29-nixpkgs";
    url = https://github.com/nixos/nixpkgs/archive/b8ab4451b53e3f8282ff3cbd8dde763e8b5e1d28.tar.gz;
    # Hash obtained using `nix-prefetch-url --unpack <url>`
    sha256 = "0cw3ff9n0zfc1k11sp8cm12g6b7x90yl23llhp8b78017x8lq71p";
  }) {};
in self: super: {
  inherit (oldBazelPkgs) bazel bazel-buildtools bazel-deps bazel-remote bazel-watcher;
}
```
this will cause a rebuild of tensorflow and all dependent packages, but you will have tensorflow again.
