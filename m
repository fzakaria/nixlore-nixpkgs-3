From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Extra arguments in `configuration.nix` with default values no longer work
Date: Tue, 14 Apr 2015 15:57:31 +0000
Message-ID: <7272.c92929002@nixpkgs.nixlore.dev>
In-Reply-To: <7272@nixpkgs.nixlore.dev>
References: <7272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7272#issuecomment-92929002
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aszlig Your suggestion doesn't seem to work.

This minimal `configuration.nix` file fails with an infinite recursion, whether I uncomment the first commented line or the second:

``` nix
{ config, pkgs, lib
, hydra_path      #1st syntax:    ? "/root/src/localrepos/hydra"
, ... }:

with lib;

let

  hydraModule = import "${hydra_path}/hydra-module.nix";

in {
  #2nd syntax:    _module.args.hydra_path = lib.mkDefault "/root/src/localrepos/hydra";

  imports = singleton hydraModule;
}
```
