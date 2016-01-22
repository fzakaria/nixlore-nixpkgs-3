From: "ryanartecona" <ryanartecona@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] NixOS manual: allow options from nix packages
Date: Fri, 22 Jan 2016 19:34:27 +0000
Message-ID: <12557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12557
X-GitHub-Login: ryanartecona
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After writing some modules for use in nixops, I wanted to build the NixOS manual with my own modules' options included. Without this patch, it would fail complaining about "toFile cannot refer to derivation outputs".

For reference, here's the code that now works:
``` nix
let
  nixopsMasterSrc = pkgs.fetchFromGitHub {
    owner  = "NixOS";
    repo   = "nixops";
    rev    = "f068cb50abb7fd39a4ba48e95f41baaff64670e4";
    sha256 = "1m967nx0aml0bx63hbgar8v13nv528w9w0rd36mxgz3cwympqhc2";
  };
  nixopsMasterPkg = (import "${nixopsMasterSrc}/release.nix" {}).build.${pkgs.stdenv.system};
  nixopsNixLibPath = "${nixopsMasterSrc}/nix";

  eval = fixMergeModules
    (concatLists [
      (utils.readDirRec ./modules)
      (import <nixpkgs/nixos/modules/module-list.nix>)
      [
        ("${nixopsNixLibPath}/options.nix")
        ("${nixopsNixLibPath}/resource.nix")
        # Need this here to manually choose the config.nixpkgs.system,
        # or else it will complain it's "used but not defined".
        (rec {
          _file = ./shell.nix;
          key = _file;
          config = {
            nixpkgs.system = mkDefault "x86_64-linux";
          };
        })
      ]
    ])
    {
      inherit pkgs;
      utils = {};
      name = "<name>"; uuid = "<uuid>";
      resources.gceImages.bootstrap = {};
    };

  manuals = import <nixpkgs/nixos/doc/manual> {
    inherit pkgs;
    options = eval.options;
    extraSources = [ nixopsMasterSrc ];
    version = "test";
    revision = "test";
  };
in
  manuals.manpages
```
(where `utils.readDirRec` is my own utility to recursively list files in a directory)

Not sure if this is the best/cleanest way to go about fixing this problem; I was mostly trying to make the smallest change possible.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12557
base-commit: de1aba33e8133b9c22fe2e1f363cb6e6fe4aa883
