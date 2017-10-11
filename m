From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rabbit MQ management UI is not accessing when running with nixos 17.09 + docker 17.09
Date: Wed, 11 Oct 2017 18:35:20 +0000
Message-ID: <30289.c335906331@nixpkgs.nixlore.dev>
In-Reply-To: <30289@nixpkgs.nixlore.dev>
References: <30289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30289#issuecomment-335906331
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disclaimer: I'm not using docker and I also don't want to run it on my machine, but here is an incomplete VM test that could be expanded to reproduce the problem (and which can also serve as a regression test once the bug has been found and fixed):
```nix
let
  dockerConfig = { pkgs, ... }: {
    virtualisation.docker.enable = true;
    virtualisation.docker.package = pkgs.docker;
    virtualisation.docker.liveRestore = false;
  };

in import <nixpkgs/nixos/tests/make-test.nix> {
  name = "docker-swarm";

  machine = { config, pkgs, ... }: let
    image = (import <nixpkgs/nixos/lib/testing.nix> {
      inherit (config.nixpkgs) system;
    }).runInMachine {
      drv = pkgs.runCommand "docker-image" {
        outputHashAlgo = "sha256";
        outputHash = "0jzlnbvc6yvrmaw0yj7bv6nlj60bnzl4178calmgcw43xgm38amw";
        outputHashMode = "recursive";
        nativeBuildInputs = [ pkgs.docker ];
      } ''
        docker pull rabbitmq:3.6.12-management
        docker save rabbitmq:3.6.12-management > "$out/image.tar"
      '';
      machine = dockerConfig;
    };

  in {
    system.build.docker-image = image;
    imports = [ dockerConfig ];
  };

  testScript = { nodes, ... }: let
    inherit (nodes.machine.config.networking) primaryIPAddress;
    inherit (nodes.machine.config.system.build) docker-image;
  in ''
    $machine->waitForUnit('multi-user.target');
    $machine->succeed(
      'docker swarm init --advertise-addr=${primaryIPAddress}',
      'docker network create ci -d overlay',
      'docker load -i ${docker-image}/image.tar',
      'docker service create --name rabbit -p 15672:15672'.
      ' rabbitmq:3.6.12-management'
    );
  '';
}
```
The issue left to solve is that `docker service create` tries to access the network:
```
machine: must succeed: docker service create --name rabbit -p 15672:15672 rabbitmq
machine# [   58.166816] dockerd[792]: time="2017-10-11T18:16:01.043841862Z" level=warning msg="failed to retrieve docker-runc version: unknown output format: runc version 1.0.0-rc4+dev
machine# [   58.169484] dockerd[792]: spec: 1.0.0
machine# [   58.171450] dockerd[792]: "
machine# [   59.784536] dockerd[792]: time="2017-10-11T18:16:02.661413928Z" level=error msg="Handler for GET /v1.32/distribution/rabbitmq:latest/json returned error: Get https://registry-1.docker.io/v2/: net/http: request canceled while waiting for connection (Client.Timeout exceeded while awaiting headers)"
```
So I'd appreciate it if some of the docker users here have an idea on how to run `docker service create` without network access.

Another issue with this test is that the `docker-image` derivation is very likely to be not deterministic, so in order to add such a test to `<nixpkgs>` we'd need to make sure that the output is deterministic, maybe docker has a way to specify to pull an _exact_ version of a particular image?

Cc: @grahamc
