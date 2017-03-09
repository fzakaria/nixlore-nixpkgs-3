From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: postgres initdb doesn't work from command line on Nixos
Date: Thu, 09 Mar 2017 01:18:45 +0000
Message-ID: <23655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23655
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Calling `initdb` doesn't seem to work from the command line:

```
# sudo -u postgres initdb -D /tmp/testpostgres2
The files belonging to this database system will be owned by user "postgres".
This user must also own the server process.

initdb: file "/run/current-system/sw/share/postgres.bki" does not exist
This might mean you have a corrupted installation or identified
the wrong directory with the invocation option -L.
```

But using the full path of the symlink `/run/current-system/sw/bin/initdb -> /nix/store/fd05p8jff2avl2jjd505hhllj6n88rad-postgresql-9.5.5/bin/initdb` directly, it works:

```
# sudo -u postgres /nix/store/fd05p8jff2avl2jjd505hhllj6n88rad-postgresql-9.5.5/bin/initdb -D /tmp/testpostgres1
The files belonging to this database system will be owned by user "postgres".
This user must also own the server process.

The database cluster will be initialized with locale "en_US.UTF-8".
The default database encoding has accordingly been set to "UTF8".
The default text search configuration will be set to "english".

Data page checksums are disabled.

creating directory /tmp/testpostgres1 ... ok
creating subdirectories ... ok
...
syncing data to disk ... ok

WARNING: enabling "trust" authentication for local connections
You can change this by editing pg_hba.conf or using the option -A, or
--auth-local and --auth-host, the next time you run initdb.

Success. You can now start the database server using:

    /nix/store/fd05p8jff2avl2jjd505hhllj6n88rad-postgresql-9.5.5/bin/pg_ctl -D /tmp/testpostgres1 -l logfile start
```

I think it's because `which initdb` resolves to `/run/current-system/sw/bin/initdb` and it tries to find `postgres.bki` by doing `../../share/postgres.bki` to `argv[0]`.

## Technical details

* Nixpkgs version: `40de598c600dcfce532802066a50f7aaac72b236`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23655
