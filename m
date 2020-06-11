From: "kamaln7" <kamaln7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: init at 3.4.1
Date: Thu, 11 Jun 2020 22:57:46 +0000
Message-ID: <87258.c642971699@nixpkgs.nixlore.dev>
In-Reply-To: <87258@nixpkgs.nixlore.dev>
References: <87258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87258#issuecomment-642971699
X-GitHub-Login: kamaln7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I appreciate your work on this! I just set it up on my machine and it works perfectly 👍  Would be happy to see it merged 😄 

I ended up installing it like this:

```nix
{ config, pkgs, ... }:
let
  xtruder = import
    (builtins.fetchTarball https://github.com/xtruder/nixpkgs/tarball/88ce5a75cbaaaf1830006501c85a6fba0c0d05c2)
    { config = config.nixpkgs.config; };
in {
  environment.systemPackages = with pkgs; [
    xtruder.code-server
  ];

  systemd.services.code-server = {
    enable = true;
    description = "Remote VSCode Server";
    after = ["network.target"];
    wantedBy = ["multi-user.target"];
    path = [ pkgs.go pkgs.git pkgs.direnv ];

    serviceConfig = {
      Type = "simple";
      ExecStart = "${xtruder.code-server}/bin/code-server";
      WorkingDirectory = "/home/kamal";
      NoNewPrivileges = true;
      User = "kamal";
      Group = "nogroup";
    };
  };
}
```
