From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/postgresql: support 0750 for data directory
Date: Fri, 14 Feb 2020 18:39:17 +0000
Message-ID: <65245.c586416373@nixpkgs.nixlore.dev>
In-Reply-To: <65245@nixpkgs.nixlore.dev>
References: <65245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65245#issuecomment-586416373
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rethought my approach. Let's not support pre11 versions THAT much. It is enough to just ensure state dir has 0700 mode for old PG.

So now dir mode is enforced only when PG is older than 11. This fixes a nasty issue when you add tmpfiles rule to make PG group-accessible and suddenly on next reboot PG doesn't start (yes, I had this...).

Now all 3 examples below start postgres, and last are possible ways to set group mode.
```
{
  documentation.nixos.enable = false;

  containers.test1.config = {config, pkgs, ...}: 
        {
          services.postgresql.enable = true;
          services.postgresql.port = 10000;
          services.postgresql.package = pkgs.postgresql_10;
          systemd.tmpfiles.rules = [ ''d "${config.services.postgresql.dataDir}" 0750 - - -''  ];
        };
  containers.test2.config = {config, ...}: 
        {
          services.postgresql.enable = true;
          services.postgresql.port = 10000;
          systemd.tmpfiles.rules = [ ''d "${config.services.postgresql.dataDir}" 0750 - - -''  ];
        };
  containers.test3.config = {config, ...}: 
        {
          services.postgresql.enable = true;
          services.postgresql.port = 10001;
          services.postgresql.initdbArgs = [ "--allow-group-access" ];
        };
}
```
