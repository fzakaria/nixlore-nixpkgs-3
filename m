From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Postgresql fails to start
Date: Wed, 27 Nov 2019 19:25:50 +0000
Message-ID: <74357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74357
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Postgresql doesn't start like it should.

```bash
$ sudo nixos-rebuild switch
warning: the following units failed: postgresql.service

● postgresql.service - PostgreSQL Server
   Loaded: loaded (/nix/store/78ii578wn9p34mk9mysp062pm8cfmv6x-unit-postgresql.service/postgresql.service; enabled; vendor preset: enabled)
   Active: failed (Result: timeout) since Wed 2019-11-27 18:56:54 GMT; 24ms ago
  Process: 30277 ExecStartPre=/nix/store/b05w0kz1bakdxsin22cc2rzbjgn20f6n-unit-script-postgresql-pre-start (code=exited, status=0/SUCCESS)
  Process: 30278 ExecStart=/nix/store/r56w83b1d6q765q22y0cxnpvkw5ng5qi-unit-script-postgresql-start (code=exited, status=0/SUCCESS)
  Process: 30287 ExecStartPost=/nix/store/cpcn1d2dlqbgc6nd7998852syv4jm241-unit-script-postgresql-post-start (code=exited, status=1/FAILURE)
 Main PID: 30278 (code=exited, status=0/SUCCESS)
       IP: 561B in, 561B out
      CPU: 21.760s

Nov 27 18:56:54 nixos sudo[2186]: pam_unix(sudo:session): session closed for user postgres
Nov 27 18:56:54 nixos r56w83b1d6q765q22y0cxnpvkw5ng5qi-unit-script-postgresql-start[30278]: 2019-11-27 18:56:54.390 GMT [30278] LOG:  database system is shut down
Nov 27 18:56:54 nixos sudo[2190]:     root : TTY=unknown ; PWD=/ ; USER=postgres ; COMMAND=/nix/store/8nkh2k4hk593chydy3jcvbpn2harfsfh-postgresql-11.5/bin/psql --port=5432 -d postgres -c
Nov 27 18:56:54 nixos sudo[2190]: pam_unix(sudo:session): session opened for user postgres by (uid=0)
Nov 27 18:56:54 nixos sudo[2190]: pam_unix(sudo:session): session closed for user postgres
Nov 27 18:56:54 nixos cpcn1d2dlqbgc6nd7998852syv4jm241-unit-script-postgresql-post-start[30287]: /nix/store/cpcn1d2dlqbgc6nd7998852syv4jm241-unit-script-postgresql-post-start: line 5: kill: (30278) - No such process
Nov 27 18:56:54 nixos systemd[1]: postgresql.service: Control process exited, code=exited, status=1/FAILURE
Nov 27 18:56:54 nixos systemd[1]: postgresql.service: Failed with result 'timeout'.
Nov 27 18:56:54 nixos systemd[1]: Failed to start PostgreSQL Server.
Nov 27 18:56:54 nixos systemd[1]: postgresql.service: Consumed 21.760s CPU time, received 561B IP traffic, sent 561B IP traffic.
warning: error(s) occurred while switching to the new configuration
```

**To Reproduce**

Install and uninstall postgresql many times and it will happen. It is not easy to reproduce.

configuration.nix:
```nix
services.postgresql = {
      enable = true;
      ensureDatabases = [ "dice-game" ];
      authentication = pkgs.lib.mkForce "host all all 127.0.0.1/32 trust";
      package = pkgs.postgresql_11;
    };
```

**Expected behavior**

Nothing appears on the terminal and `postgresql` is started.

**Additional context**
I played around with postgresql. Disabling it re-enabling it. Deleting `/var/lib/postgresql/`. And at some point this happened.

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.84, NixOS, 19.09.1320.4ad6f1404a8 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(nils): `"nixos-unstable-20.03pre202088.e89b21504f3"`
 - channels(root): `"nixos-19.09.1320.4ad6f1404a8"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

@thoughtpolice

---
GitHub: https://github.com/NixOS/nixpkgs/issues/74357
