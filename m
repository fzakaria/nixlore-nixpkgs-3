From: "seagreen" <seagreen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PostgreSQL Fails to start because of permissions issue
Date: Thu, 18 Jun 2015 15:29:12 +0000
Message-ID: <8388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8388
X-GitHub-Login: seagreen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The end of the output for `nixos-rebuild switch`:

```
● postgresql.service - PostgreSQL Server
   Loaded: loaded (/nix/store/2knif8fg82a77val6557v5w64p74k83w-unit-postgresql.service/postgresql.service)
   Active: failed (Result: exit-code) since Thu 2015-06-18 11:15:00 EDT; 10ms ago
  Process: 9389 ExecStartPost=/nix/store/sl792mpfp7fml43gn9v5x1g7i0134nh6-unit-script/bin/postgresql-post-start (code=exited, status=1/FAILURE)
  Process: 9388 ExecStart=postgres (code=exited, status=1/FAILURE)
  Process: 9375 ExecStartPre=/nix/store/sbfssganl9ngh9jdvgb79pnxhi278mh6-unit-script/bin/postgresql-pre-start (code=exited, status=0/SUCCESS)
 Main PID: 9388 (code=exited, status=1/FAILURE)

Jun 18 11:15:00 nivian postgres[9388]: FATAL:  the database system is starting up
Jun 18 11:15:00 nivian postgres[9388]: FATAL:  could not open file "/nix/store/f16a88a7k26121j7g4b8g92rfmgjk7pq-postgresql.conf": Permission denied
Jun 18 11:15:00 nivian postgres[9388]: LOG:  startup process (PID 9395) exited with exit code 1
Jun 18 11:15:00 nivian postgres[9388]: LOG:  aborting startup due to startup process failure
Jun 18 11:15:00 nivian systemd[1]: postgresql.service: main process exited, code=exited, status=1/FAILURE
Jun 18 11:15:00 nivian postgresql-post-start[9389]: /nix/store/sl792mpfp7fml43gn9v5x1g7i0134nh6-unit-script/bin/postgresql-post-start: line 3: kill: (9388) - No such process
Jun 18 11:15:00 nivian systemd[1]: postgresql.service: control process exited, code=exited status=1
Jun 18 11:15:00 nivian systemd[1]: Failed to start PostgreSQL Server.
Jun 18 11:15:00 nivian systemd[1]: Unit postgresql.service entered failed state.
Jun 18 11:15:00 nivian systemd[1]: postgresql.service failed.
warning: error(s) occured while switching to the new configuration
```

Relevant part of configuration.nix:

```
  services.postgresql = {
    enable = true;
    package = pkgs.postgresql94;
    port = 5432; # Make the default explicit.
    authentication = pkgs.lib.mkForce
      ''
        local    all all                trust
        host     all all 127.0.0.1/32   trust
      '';
  };
```

NixOS version: 15.06.git.e1af50c (Dingo)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8388
