From: "schneefux" <schneefux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?mysql.initialDatabases.=E2=80=A6.schema_is_not_of_type_`null_or?= =?utf-8?q?_path`?=
Date: Sat, 30 Mar 2019 13:26:45 +0000
Message-ID: <58582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58582
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I have the following mysql configuration:
```nix
services.mysql = {
  enable = true;
  package = pkgs.mysql;
  initialDatabases = [
    { name = "nextcloud"; schema = ""; }
  ];
  initialScript = /etc/nixos/setup-credentials.sql;
};
```
With the changes from #57550, I get the error
> The option value 'services.mysql.initialDatabases.[definition 1-entry 1].schema" in `/etc/nixos/configuration.nix' is not of type 'null or path'.

Is this intentional?

I looked further and saw that as of #25950, `schema` is now optional. Removing it I get the error
> cannot coerce null to a string, at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/services/databases/mysql.nix:363:66

### Steps to reproduce

see above

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.98, NixOS, 19.09pre173381.2b9aa0ac90e (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.09pre174075.aaae785f903"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58582
