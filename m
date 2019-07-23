From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgres initdb doesn't work from command line on Nixos
Date: Tue, 23 Jul 2019 18:14:55 +0000
Message-ID: <23655.c514323824@nixpkgs.nixlore.dev>
In-Reply-To: <23655@nixpkgs.nixlore.dev>
References: <23655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23655#issuecomment-514323824
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Made a test for this:
```
let
  pkgs = import <nixpkgs> { };
in
with import <nixpkgs/nixos/lib/testing.nix> { inherit pkgs; system = builtins.currentSystem; };
with pkgs.lib;

makeTest {
    name = "pg-initdb";

    machine = {...}:
      {
        documentation.enable = false;
        services.postgresql.enable = true;
        services.postgresql.package = pkgs.postgresql_9_6;

        # environment.pathsToLink = [
        #  "/share/postgresql"
        # ];
      };

    testScript = ''
      $machine->start;
      $machine->succeed("sudo -u postgres initdb -D /tmp/testpostgres2");
      $machine->shutdown;
    '';

  }
```
After https://github.com/NixOS/nixpkgs/pull/62271 it is now possible to link only PG dir (and not whole `/share`). However I don't quite understand why isn't `/share` linked by default.

When `postgresql` is installed through `nix-env`, all works because `/share` is at correct place.

I'll prepare PR
