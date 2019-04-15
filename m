From: "gbiscuolo" <gbiscuolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos services.restya-board: restya-board-init.service failure
Date: Mon, 15 Apr 2019 20:38:04 +0000
Message-ID: <59636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59636
X-GitHub-Login: gbiscuolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`restya-board-init.service` fails when installing service.restya-board using a custom `database.name` option; this is the service status:

```
[root@SWboard:~]# sudo systemctl status restya-board-init.service
● restya-board-init.service - Restya board initialization
   Loaded: loaded (/nix/store/bn4ljg4bn631ly2ii5vni3qckl7zwg0r-unit-restya-board-init.service/restya-board-init.service; enabled; vendor preset: enabled)
   Active: failed (Result: exit-code) since Mon 2019-04-15 20:17:01 UTC; 6s ago
  Process: 3561 ExecStart=/nix/store/yzid87chgwsswjlc5q4rvwmmvk9qhlnh-unit-script-restya-board-init-start (code=exited, status=2)
 Main PID: 3561 (code=exited, status=2)

Apr 15 20:16:54 SWboard sudo[3591]:     root : TTY=unknown ; PWD=/ ; USER=postgres ; COMMAND=/nix/store/igsfm3nkiqf0wgrhvi49mgmfc7n1290x-postgresql-9.6.12/bin/psql -U postgres -c CREATE DATABAS>
Apr 15 20:16:54 SWboard sudo[3591]: pam_unix(sudo:session): session opened for user postgres by (uid=0)
Apr 15 20:17:01 SWboard yzid87chgwsswjlc5q4rvwmmvk9qhlnh-unit-script-restya-board-init-start[3561]: CREATE DATABASE
Apr 15 20:17:01 SWboard sudo[3594]:     root : TTY=unknown ; PWD=/ ; USER=restya-board ; COMMAND=/nix/store/igsfm3nkiqf0wgrhvi49mgmfc7n1290x-postgresql-9.6.12/bin/psql -U restya_board -d restya>
Apr 15 20:17:01 SWboard sudo[3594]: pam_unix(sudo:session): session opened for user restya-board by (uid=0)
Apr 15 20:17:01 SWboard yzid87chgwsswjlc5q4rvwmmvk9qhlnh-unit-script-restya-board-init-start[3561]: psql: FATAL:  Peer authentication failed for user "restya_board"
Apr 15 20:17:01 SWboard sudo[3594]: pam_unix(sudo:session): session closed for user restya-board
Apr 15 20:17:01 SWboard systemd[1]: restya-board-init.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
Apr 15 20:17:01 SWboard systemd[1]: restya-board-init.service: Failed with result 'exit-code'.
Apr 15 20:17:01 SWboard systemd[1]: Failed to start Restya board initialization.
```

The issue is caused by the hardcoded database name in [`postgres.authentication` definition](https://github.com/NixOS/nixpkgs/blob/fd05e3407ea1acea58b73e3a699ba35375343e65/nixos/modules/services/web-apps/restya-board.nix#L379): the database name should be ` ${cfg.database.name}`.

I have not tested it directly but looking at the module source code I'm almost sure this also applies to  `database.user` and `user` options.

### Steps to reproduce

Use this service declaration:

```
  services.restya-board = {
       enable = true;
       virtualHost.listenHost = "192.168.200.13";
       virtualHost.serverName = "xtboard.MASKED.TLD";
       database.name = "restya_xtboard";
       timezone = "CET";
  };
```

## Technical details

```
$ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/9z1b1ldrhxh7brsi6fxnyjm7gk8kiynv-bash-interactive-4.4-p23-dev
copying path '/nix/store/9z1b1ldrhxh7brsi6fxnyjm7gk8kiynv-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.104, NixOS, 19.03.172138.5c52b25283a (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.03.172138.5c52b25283a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59636
