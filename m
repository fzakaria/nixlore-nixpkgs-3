From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Starting postgresql demands that `/run/postgresql` exists
Date: Mon, 30 Mar 2020 12:12:05 +0000
Message-ID: <83770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83770
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

If you just use the postgresql package with `pg_ctl start`, it will try to create a lockfile/socket file under `/run/postgresql`. This directory naturally doesn't exist on NixOS.

By default this is meant to go into `/tmp` according to the sample configuration. But recently... it was changed to `/run/postgresql` somehow. Not sure what caused this since I update my nixpkgs commit revision.

To resolve, you must do `sudo mkdir /run/postgresql && sudo chmod o+w /run/postgresql`.

I think running postgresql manually should not require to use sudo. And should be able to run directly from non-sudo user. This was how it behaved a year ago.

**To Reproduce**

Steps to reproduce the behavior:
1. Get `postgresql`.
2. Use `initdb`
3. Then try `pg_ctl start`.

You'll get something like:

```
> loja-api@0.0.1 database:start /home/cmcdragonkai/Projects/matrix/loja-api
> pg_ctl start -w -o "-h '$PGHOST'"

waiting for server to start....2020-03-30 23:06:59.871 AEDT [21374] LOG:  listening on IPv6 address "::1", port 5432
2020-03-30 23:06:59.871 AEDT [21374] LOG:  listening on IPv4 address "127.0.0.1", port 5432
2020-03-30 23:06:59.872 AEDT [21374] FATAL:  could not create lock file "/run/postgresql/.s.PGSQL.5432.lock": No such file or directory
2020-03-30 23:06:59.872 AEDT [21374] LOG:  database system is shut down
 stopped waiting
pg_ctl: could not start server
Examine the log output.
```

**Metadata**

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.98, matrix-ml, noversion`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `""`
 - nixpkgs: `/etc/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83770
