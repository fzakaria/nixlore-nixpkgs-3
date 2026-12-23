From: "claudiofreitas" <claudiofreitas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/immich: psql: error: connection to server on socket "/run/postgresql/.s.PGSQL.xxxx" failed: No such file or directory
Date: Wed, 23 Dec 2026 03:54:16 +0000
Message-ID: <606264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606264
X-GitHub-Login: claudiofreitas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

After updating my flake.nix to latest nixos-unstable, immich and forgejo (both depend on postgresql) will not start.

My troubleshoot:

```sh
sudo systemctl --failed
  UNIT                     LOAD   ACTIVE SUB    DESCRIPTION
● postgresql-setup.service loaded failed failed PostgreSQL Setup Scripts
```

```sh
sudo journalctl -eu postgresql-setup.service
(...redacted warnings...)
Nov 07 14:53:22 frost psql[2254]: psql: error: connection to server on socket "/run/postgresql/.s.PGSQL.8022" failed: No such file or directory
Nov 07 14:53:22 frost psql[2254]:         Is the server running locally and accepting connections on that socket?
Nov 07 14:53:22 frost systemd[1]: postgresql-setup.service: Control process exited, code=exited, status=2/INVALIDARGUMENT
Nov 07 14:53:22 frost systemd[1]: postgresql-setup.service: Failed with result 'exit-code'.
Nov 07 14:53:22 frost systemd[1]: Failed to start PostgreSQL Setup Scripts.
```

(Log that I have saved above is from Nov 07, but it is the same as today Dec 23. I copied from my previous [thread](https://discourse.nixos.org/t/psql-error-connection-to-server-on-socket-run-postgresql-s-pgsql-8022-failed-no-such-file-or-directory-and-collation-version-mismatch/81026) I had opened on discourse, which I initially thought the issue to be related to a warning.)

```sh
ls /run/postgresql
Permissions Size User     Name
srwxrwxrwx     - postgres  .s.PGSQL.8017
.rw-r-----    60 postgres  .s.PGSQL.8017.lock
```

After I `zfs rollback` to the previous snapshot immediatelly before `nix flake update`:

```sh
ls /run/postgresql
Permissions Size User     Name
srwxrwxrwx     - postgres  .s.PGSQL.5432
.rw-r-----    60 postgres  .s.PGSQL.5432.lock
```

What I observed is that after the `nix flake update`, the socket name changes from `/run/postgresql/.s.PGSQL.5432` to `/run/postgresql/.s.PGSQL.8017`, and the error on journalctl mentions `/run/postgresql/.s.PGSQL.8022` does not exist.

Relevant files:

**immich.nix**:
```nix
{...}: {
  services.immich = {
    enable = true;
    port = 8021;
    host = "0.0.0.0";
    openFirewall = true;
    database.port = 8022; # 👈 The part of the socket name it complains not existing
  };
}

```

**forgejo.nix**:
```nix
{...}: {
  services.forgejo = {
    enable = true;
    database = {
      type = "postgres";
      port = 9017;
    };
    settings = {
      server = {
        DOMAIN = "redacted";
        ROOT_URL = "https://redacted";
        HTTP_PORT = 8017; # 👈 The part of the socket name that gets created instead of "5432" after nix flake update
      };
      service.DISABLE_REGISTRATION = false;
    };
  };
}
```

The file contents above are the same before and after `nix flake update`.

Although I am not sure if the bug is on immich, forgejo or psql modules, I am reporting as immich because the last `nix flake update` that I performed and worked was from 2026-10-05 (rev 7c43f080a7f28b2774f3b3f43234ca11661bf334), and immediately after this date (on 2026-10-07) the [history of /services/web-apps/immich.nix](https://github.com/NixOS/nixpkgs/commits/nixos-unstable/nixos/modules/services/web-apps/immich.nix) shows 2 commits related to db port ([34990f9](https://github.com/NixOS/nixpkgs/commit/34990f95f837687e21c7ba28b421a4e52ad2f74a) and [134b526](https://github.com/NixOS/nixpkgs/commit/134b526cacc18f434e9841cc1177d99b9b7d5c9f)) which I believe to be significant, while [forgejo history](https://github.com/NixOS/nixpkgs/commits/nixos-unstable/nixos/modules/services/misc/forgejo.nix) didn't show anything significant. If the issue is within another module, please instruct me and I can correct this issue.

### Steps to reproduce

Described in the bug description.

### Expected behaviour

Immich, Forgejo and Postgresql to run without issues.
And if my setup is conflicting, I expect the rebuild to break and warn me of what I need to address to solve it (considering that the port configuration might not be compliant anymore with the new module implementations).

### Screenshots

_No response_

### Relevant log output

```console
Included in the description.
```

### Additional context

_No response_

### System metadata

```sh
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.55, NixOS, 26.11 (Zokor), 26.11.20261003.a7868a7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/5wwvz80gd6v1z981bsrvr7c1vhkyc3as-source`
```

### Notify maintainers

@diogotcorreia
@dotlambda
@jvanbruegge
@Scrumplex
@titaniumtown
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606264
