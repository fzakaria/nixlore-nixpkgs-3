From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: nixos-generate-config
Date: Thu, 17 Jan 2019 15:13:41 +0000
Message-ID: <54174.c455206832@nixpkgs.nixlore.dev>
In-Reply-To: <54174@nixpkgs.nixlore.dev>
References: <54174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54174#issuecomment-455206832
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was previously done in https://github.com/NixOS/nixpkgs/pull/48122 but it was reverted.

As a hack, you can create the following `nixos-tools.nix`:
```nix
{ pkgs ? import <nixpkgs> {} }:
let
  config.nix.package = pkgs.nix;
  config.system.nixos = {
    release = "Koi";
    version = "19.03";
    codeName = "Koi";
    revision = "foo";
  };

  inherit (pkgs) lib;

  tools = import <nixpkgs/nixos/modules/installer/tools/tools.nix> { inherit pkgs lib config; };

in tools.config.system.build
```
and then run `nix-env -f nixos-tools.nix -iA nixos-generate-config`.
