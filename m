From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: Put config builder into pkgs
Date: Fri, 03 Aug 2018 09:46:59 +0000
Message-ID: <44322.c410203835@nixpkgs.nixlore.dev>
In-Reply-To: <44322@nixpkgs.nixlore.dev>
References: <44322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44322#issuecomment-410203835
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

People who want this should probably just use the nix-daemon module directly, e.g.
```
(import <nixpkgs/nixos/lib/eval-config.nix> {
  system = "x86_64-linux";
  modules =
    [ <nixpkgs/nixos/modules/services/misc/nix-daemon.nix>
      {
        nix.useSandbox = true;
        nix.buildCores = 32;
      }
    ];
}).config.environment.etc."nix/nix.conf".source
```
or if you want to avoid evaluating all of NixOS:
```
(import <nixpkgs/nixos/lib/eval-config.nix> {
  system = "x86_64-linux";
  baseModules = [];
  check = false;
  modules =
    [ <nixpkgs/nixos/modules/services/misc/nix-daemon.nix>
      <nixpkgs/nixos/modules/system/etc/etc.nix>
      <nixpkgs/nixos/modules/misc/nixpkgs.nix>
      {
        nix.useSandbox = true;
        nix.buildCores = 32;
      }
    ];
}).config.environment.etc."nix/nix.conf".source
```
