From: "flosse" <flosse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable: postgresql cannot open postgresql.conf permission denied
Date: Thu, 12 May 2016 23:15:39 +0000
Message-ID: <8451.c218912204@nixpkgs.nixlore.dev>
In-Reply-To: <8451@nixpkgs.nixlore.dev>
References: <8451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8451#issuecomment-218912204
X-GitHub-Login: flosse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just enabled the `postgresql` on NixOS `16.03.767.d3456dc (Emu)` and it doesn't work (`could not create lock file "/tmp/.s.PGSQL.5432.lock": Permission denied`). 
How can I fix that?

```
warning: the following units failed: postgresql.service

● postgresql.service - PostgreSQL Server
   Loaded: loaded (/nix/store/dq5z1svjvsryy44n73rbxzam6zn4s365-unit-postgresql.service/postgresql.service; bad; vendor preset: enabled)
   Active: failed (Result: exit-code) since Fr 2016-05-13 01:08:26 CEST; 19ms ago
  Process: 3587 ExecStartPost=/nix/store/4s64g4clks7h5sbnkf1b111m5kim61gv-unit-script/bin/postgresql-post-start (code=exited, status=1/FAILURE)
  Process: 3586 ExecStart=/nix/store/q59q1zaxkj84wg8hqgg5k8i87kblafj8-unit-script/bin/postgresql-start (code=exited, status=1/FAILURE)
  Process: 3581 ExecStartPre=/nix/store/yrvcywfydwaa7f26z787lafkb85y81zx-unit-script/bin/postgresql-pre-start (code=exited, status=0/SUCCESS)
 Main PID: 3586 (code=exited, status=1/FAILURE)

Mai 13 01:08:26 flosse postgresql-start[3586]:     postgres -D /var/db/postgresql
Mai 13 01:08:26 flosse postgresql-start[3586]: or
Mai 13 01:08:26 flosse postgresql-start[3586]:     pg_ctl -D /var/db/postgresql -l logfile start
Mai 13 01:08:26 flosse postgresql-start[3586]: FATAL:  could not create lock file "/tmp/.s.PGSQL.5432.lock": Permission denied
Mai 13 01:08:26 flosse systemd[1]: postgresql.service: Main process exited, code=exited, status=1/FAILURE
Mai 13 01:08:26 flosse postgresql-post-start[3587]: /nix/store/4s64g4clks7h5sbnkf1b111m5kim61gv-unit-script/bin/postgresql-post-start: Zeile 3: kill: (3586) - No such process
Mai 13 01:08:26 flosse systemd[1]: postgresql.service: Control process exited, code=exited status=1
Mai 13 01:08:26 flosse systemd[1]: Failed to start PostgreSQL Server.
Mai 13 01:08:26 flosse systemd[1]: postgresql.service: Unit entered failed state.
Mai 13 01:08:26 flosse systemd[1]: postgresql.service: Failed with result 'exit-code'.

```

**edit:** same with `16.03.769.f98d57b (Emu)`
