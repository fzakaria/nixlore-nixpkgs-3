From: "rzetterberg" <rzetterberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-unstable: postgresql cannot open postgresql.conf permission denied
Date: Sun, 21 Jun 2015 21:55:58 +0000
Message-ID: <8451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8451
X-GitHub-Login: rzetterberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After rebooting today postgresql could not be started and gave me this error: 

```
Jun 21 23:44:26 nixos postgres[9337]: FATAL:  the database system is starting up
Jun 21 23:44:26 nixos postgres[9337]: LOG:  database system was interrupted; last known up at 2015-06-21 12:00:04 GMT
Jun 21 23:44:26 nixos postgres[9337]: FATAL:  could not open file "/nix/store/zc56v89gqvgmibfhqqp5c71s827ayhmw-postgresql.conf": Permission denied
Jun 21 23:44:26 nixos postgres[9337]: LOG:  startup process (PID 9349) exited with exit code 1
Jun 21 23:44:26 nixos postgres[9337]: LOG:  aborting startup due to startup process failure
Jun 21 23:44:26 nixos systemd[1]: postgresql.service: main process exited, code=exited, status=1/FAILURE
Jun 21 23:44:26 nixos postgresql-post-start[9338]: /nix/store/sl792mpfp7fml43gn9v5x1g7i0134nh6-unit-script/bin/postgresql-post-start: line 3: kill: (9
Jun 21 23:44:26 nixos systemd[1]: postgresql.service: control process exited, code=exited status=1
Jun 21 23:44:26 nixos systemd[1]: Failed to start PostgreSQL Server.
Jun 21 23:44:26 nixos systemd[1]: Unit postgresql.service entered failed state.
Jun 21 23:44:26 nixos systemd[1]: postgresql.service failed.
```

My system:

``` bash
$ nixos-version
15.06pre64030.e1af50c (Dingo)
$ sudo nix-channel --list
nixos https://nixos.org/channels/nixos-unstable
```

I'm only using the minimal arguments for the postgresql service: 

``` nix
    services.postgresql = {
      enable  = true;
      package = pkgs.postgresql;
    };
```

Contents of `/var/db/postgresql`:

``` bash
# ls -la
total 64
drwx------ 14 postgres postgres 4096 Jun 21 23:44 .
drwxr-xr-x  4 root     root     4096 Jun 10 21:41 ..
drwx------  8 postgres postgres 4096 Jun 21 13:54 base
drwx------  2 postgres postgres 4096 Jun 21 13:56 global
drwx------  2 postgres postgres 4096 Apr  3 15:06 pg_clog
drwx------  4 postgres postgres 4096 Apr  3 15:06 pg_multixact
drwx------  2 postgres postgres 4096 Jun 21 23:44 pg_notify
drwx------  2 postgres postgres 4096 Apr  3 15:06 pg_serial
drwx------  2 postgres postgres 4096 Apr  3 15:06 pg_snapshots
drwx------  2 postgres postgres 4096 Jun 21 21:57 pg_stat_tmp
drwx------  2 postgres postgres 4096 Apr  3 15:06 pg_subtrans
drwx------  2 postgres postgres 4096 Apr  3 15:06 pg_tblspc
drwx------  2 postgres postgres 4096 Apr  3 15:06 pg_twophase
-rw-------  1 postgres postgres    4 Apr  3 15:06 PG_VERSION
drwx------  3 postgres postgres 4096 Apr  3 15:06 pg_xlog
lrwxrwxrwx  1 root     root       59 Jun 21 23:44 postgresql.conf -> /nix/store/zc56v89gqvgmibfhqqp5c71s827ayhmw-postgresql.conf
-rw-------  1 postgres postgres   75 Jun 21 23:44 postmaster.opts
```

Permissions of the file that could not be opened:

``` bash
# ls -la /nix/store/zc56v89gqvgmibfhqqp5c71s827ayhmw-postgresql.conf 
-r--r--r-- 1 root nixbld 182 Jan  1  1970 /nix/store/zc56v89gqvgmibfhqqp5c71s827ayhmw-postgresql.conf
```

I have tried to remove the postgresql service, ran `nixos-rebuild switch`, clean the store with `nix-collect-garbage` and `sudo nix-collect-garbage -d`, then finally enabling postgresql service and running `nixos-rebuild switch`. To see whether the config files would be created anew and the permission problem could be solved. That did not solve the problem however. 

I can read the file in question as a normal user.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8451
