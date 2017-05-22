From: "ajarara" <ajarara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add piwik package and service
Date: Mon, 22 May 2017 03:09:27 +0000
Message-ID: <25266.c302988959@nixpkgs.nixlore.dev>
In-Reply-To: <25266@nixpkgs.nixlore.dev>
References: <25266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25266#issuecomment-302988959
X-GitHub-Login: ajarara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addendum:

I nuked my external host and restored from a snapshot to test setting up mysql via nixos module. It went well (with one oddity noted below).
``` nix
  services.mysql = {
    enable = true;
    dataDir = "/var/db/mysql";
    package = pkgs.mysql55;  # make sure not to use mysql 5.7, see below for issue explaining why
    initialScript = pkgs.writeText "piwik-sql-init" ''
      CREATE USER 'piwikuser'@'localhost' IDENTIFIED BY '${builtins.readFile ./secrets/piwikCreds}';
      GRANT ALL PRIVILEGES ON analytics . * TO 'piwikuser'@'localhost';
    '';
  };
```
No need to muck about doing it manually.

See #24400 for why I don't use pkgs.mysql57.

The strange exception was that I had [this same issue](https://github.com/NixOS/nixpkgs/issues/15580) when building from the piwik-package branch this time around (but not before). xsltproc would run oom while parsing nixos-manpages. Not sure what is going on here.

Edit: The xsltproc leak occured with or without the initialScript configuration.
