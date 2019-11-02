From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Invidious: init
Date: Sat, 02 Nov 2019 13:58:19 +0000
Message-ID: <67664.c549046295@nixpkgs.nixlore.dev>
In-Reply-To: <67664@nixpkgs.nixlore.dev>
References: <67664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67664#issuecomment-549046295
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least for now the hash seems to still be correct.

Regarding the PR overall: I'm kind of stuck thinking about how to do a configurable database the best. Because what I really want is to run the database on one machine and the service on another. Reason is that invidious the service doesn't work well on servers because the IP there is easily blocked, so I want to run that always on the local machine. The data however should be on a single server, so it can be used by all service instances to serve the same data, such that I don't have to sync my subscriptions manually.

The current module however only supports a local database, which I did because then you don't need a database password (uses unix user authentication).

But now the thing is: When I enable the service with a local database on a machine, it shouldn't need a password. However in order for other machines running the service to access the database, they *do* need a password. So should I require a database password with a local database just in case other machines want to use it? Maybe I need an `allowDatabaseFromOutside` option. Also maybe I need a `onlyDatabase` option for when I only want to run the database on a machine and not the service.

Here's a mockup of what might work:

```nix
# Invidious options
{
  options = {
    # Turn this on to have a zero configuration local invidious working
    enabled = mkEnableOption "..";

    # Enable only the service
    enableService = mkEnableOption "..";

    # Enable only the database
    database.enable = mkEnableOption "..";

    # When password is not set only allow passwordless local unix user authentication
		database.password = mkOption {};
  };

  config = mkMerge [
    (mkIf cfg.enabled {
      enableService = mkDefault true;
      database.enable = mkDefault true;
    })
    (mkIf cfg.database.enable {
      assertions = [{
        # Require a password when the database won't used locally
        assertion = !cfg.enableService -> cfg.database.password != null;
      }];
    })
    (mkIf cfg.enableService {
      # ...
    })
  ];
}
```

@aanderse Maybe you have some opinions on this too?
