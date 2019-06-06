From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cassandra: Argument list too long
Date: Thu, 06 Jun 2019 09:30:53 +0000
Message-ID: <62765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62765
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`services.cassandra.enable = true;` is unusable because of the dreaded `Argument list too long` error.

### Steps to reproduce

Create a container with this config:

```
{ ... }: {
  services.cassandra.enable = true;
}
```
Log into the container.

```
[root@cassandra:~]# journalctl | grep Argument
Jun 06 09:22:07 cassandra cassandra[334]: /nix/store/97gl5mlbfj91n1b64bp5lngnp8cig13n-cassandra-3.11.3/bin/cassandra: line 5: /nix/store/97gl5mlbfj91n1b64bp5lngnp8cig13n-cassandra-3.11.3/bin/cassandra: Argument list too long
[root@cassandra:~]# systemctl status cassandra
● cassandra.service - Apache Cassandra service
   Loaded: loaded (/nix/store/rj2jv6p04ma9qgm592sa9h2xfiqyfyjf-unit-cassandra.service/cassandra.service; enabled; vendor preset: enabled)
   Active: failed (Result: exit-code) since Thu 2019-06-06 09:22:07 UTC; 6min ago
  Process: 334 ExecStart=/nix/store/97gl5mlbfj91n1b64bp5lngnp8cig13n-cassandra-3.11.3/bin/cassandra -f (code=exited, status=126)
 Main PID: 334 (code=exited, status=126)

Jun 06 09:22:06 cassandra systemd[1]: Started Apache Cassandra service.
Jun 06 09:22:07 cassandra systemd[1]: cassandra.service: Main process exited, code=exited, status=126/n/a
Jun 06 09:22:07 cassandra systemd[1]: cassandra.service: Failed with result 'exit-code'.
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.45, NixOS, 19.09pre180832.c7bcd4277cc (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre180832.c7bcd4277cc, musnix"`
 - channels(turion): `"nixos-19.03-19.03.172729.0ab85f4d872, nixos-unstable-newer-19.09pre180443.4dd5c93998d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62765
