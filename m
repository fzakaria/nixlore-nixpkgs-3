From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hydra service fails to correctly set PostgreSQL configuration when services.postgresql.authentication is already set
Date: Sun, 26 Nov 2017 08:36:40 +0000
Message-ID: <32063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32063
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The Hydra module for NixOS contains [a configuration setting](https://github.com/NixOS/nixpkgs/blob/8ca1b2c8ff26085faa3e7de799b3712d3c1db0ae/nixos/modules/services/continuous-integration/hydra/default.nix#L421-L424) that, on deployments with a local PostgreSQL database, is meant to add an authentication line to the `pg_hba.conf`for PostgreSQL to allow access to all Hydra-related users.

However, when the `services.postgresql.authentication` option is already set elsewhere in the system configuration, this line does not get added due to conflicting options - or presumably, the existing `authentication` configuration could be overwritten by the Hydra-specified configuration in different circumstances.

Instead, the Hydra service should *append* this authentication line to the existing `authentication` configuration when one already exists.

Workaround in the meantime: manually add `local hydra all ident map=hydra-users` to your `services.postgresql.authentication` configuration option, wherever you have currently specified it.

For the issue search: the following is the error that shows in Hydra when authentication fails due to this issue:

```
DBIx::Class::Storage::DBI::catch {...} (): DBI Connection failed: DBI connect('dbname=hydra;user=hydra;','',...) failed: FATAL: Peer authentication failed for user "hydra" at /nix/store/76s6zdh8m1zvr1rclvfsvpn1k3y7vjrl-hydra-perl-deps/lib/perl5/site_perl/5.24.3/DBIx/Class/Storage/DBI.pm line 1517. at /nix/store/f9vv25rfq30k03r8dsjb25g9hbl8jpjn-hydra-2017-11-21/libexec/hydra/lib/Hydra/Helper/CatalystUtils.pm line 356
```

... and the PostgreSQL service logs show the following:

```
Nov 26 09:28:34 desktop-home postgresql-start[29383]: LOG:  provided user name (hydra) and authenticated user name (hydra-queue-runner) do not match
Nov 26 09:28:34 desktop-home postgresql-start[29383]: FATAL:  Peer authentication failed for user "hydra"
Nov 26 09:28:34 desktop-home postgresql-start[29383]: DETAIL:  Connection matched pg_hba.conf line 1: "                                local all all ident"
```

### Steps to reproduce

1. Enable the PostgreSQL service and add a `services.postgresql.authentication` option to your system configuration (eg. `/etc/nixos/configuration.nix`).
2. Enable the Hydra service; the exact configuration does not matter, so long as you do __not__ specify a `services.hydra.dbi` option and let it default to the local database.
3. Load the Hydra web interface at the configured port (default: 3000).

For completeness' sake, below is my Hydra configuration:

```nix
    services.hydra = {
        enable = true;
        port = 3333;
        hydraURL = "http://localhost:3333/";
        notificationSender = "hydra@cryto.net";
        useSubstitutes = true;
        minimumDiskFree = 20;
        minimumDiskFreeEvaluator = 20;
    };
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.61, NixOS, 17.09.2182.7f6f0c49f0 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`                                                                                                                                                                                                                
 - channels(sven): `""`                                                                                                                                                                                                                            
 - channels(root): `"nixos-17.09.2182.7f6f0c49f0"`                                                                                                                                                                                                 
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32063
