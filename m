From: "rlupton20" <rlupton20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerized Haskell app crashes: getProtocolByName: does not exist (no such protocol name: udp)
Date: Sun, 28 Aug 2016 18:22:21 +0000
Message-ID: <18038.c242990438@nixpkgs.nixlore.dev>
In-Reply-To: <18038@nixpkgs.nixlore.dev>
References: <18038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18038#issuecomment-242990438
X-GitHub-Login: rlupton20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For future searchers, this was what I ended up with:
```
{ pkgs ? import <nixpkgs> {} , node }:
let
  minimalDocker = {
    imports = [ <nixpkgs/nixos/modules/profiles/minimal.nix> ];
    boot.isContainer = true;
    environment.etc.machine-id.text = "node";
  };

  eval = import <nixos/lib/eval-config.nix> {
    modules = [
      minimalDocker
    ];
  };

  system = eval.config.system;

in

with pkgs;
dockerTools.buildImage {
  name = "node-container";

  contents = 
    symlinkJoin "node-contents" [ node system.build.etc system.path ];

  config = {
    Cmd = [ "node-exe" "slave" "0.0.0.0" "5000" ];
    };
}
```
