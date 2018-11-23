From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cassandra does not connect to service
Date: Fri, 23 Nov 2018 14:34:49 +0000
Message-ID: <50954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50954
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I installed the cassandra service and the command line shell, but I can't connect to the service with the shell.

### Steps to reproduce

Set `services.cassandra.enable = true;` in your config. Then do:
```
$ nixos-rebuild switch
[...]
$ nix-env -iA nixos.cassandra
[...]
$ cqlsh
Connection error: ('Unable to connect to any servers', {'127.0.0.1': error(111, "Tried connecting to [('127.0.0.1', 9042)]. Last error: Connection refused")})
```

To see the output of `strace cqlsh`:
https://paste.pound-python.org/show/caIloaMHt0Na6VA6asvY/

To see the output of `journalctl -u cassandra`:
https://paste.pound-python.org/show/KEibuPSbBBtXRlQZa5K8/

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.82, NixOS, 18.09.1399.51076ed20c5 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"musnix, nixos-18.09.1399.51076ed20c5"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Config: https://gitlab.com/turion/enigmanix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50954
