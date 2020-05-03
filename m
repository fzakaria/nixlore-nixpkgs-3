From: "vidyu" <vidyu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fetchGit` requires `git` as runtime dependency
Date: Sun, 03 May 2020 09:03:59 +0000
Message-ID: <46603.c623078471@nixpkgs.nixlore.dev>
In-Reply-To: <46603@nixpkgs.nixlore.dev>
References: <46603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46603#issuecomment-623078471
X-GitHub-Login: vidyu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm building a nodejs server as a systemd service. This is what I import in my `configuration.nix`
```
{ config, pkgs, git, ... }:
let
  yarn2nix = pkgs.yarn2nix-moretea.override {
    nodejs = pkgs.nodejs-12_x;
    yarn = (pkgs.yarn.override { nodejs = pkgs.nodejs-12_x; });
  };
  my-nodejs-server = yarn2nix.mkYarnPackage {
    name = "my-nodejs-server";
    src = builtins.fetchGit {
      url = "https://gitlab.com/my-namespace/my-project.git";
      rev = "my-rev";
    };
  };
in
{
  systemd.services.my-nodejs-server = {
    serviceConfig = {
      ExecStart = "${pkgs.nodejs-12_x}/bin/node ${my-nodejs-server.outPath}/bin/my-bin";
      Restart = "always";
      RestartSec = "10s";
    };
    after = [ "network.target" ];
    wantedBy = [ "multi-user.target" ];
    environment.PORT = "4001";
  };

  environment.systemPackages = [ my-nodejs-server ];
}

```
