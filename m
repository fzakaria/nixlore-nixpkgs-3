From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enabling services.prometheus.exporters.node writes bad line to /etc/passwd
Date: Sun, 01 Sep 2019 10:11:12 +0000
Message-ID: <67874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67874
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Enabling prometheus-node-exporter with `services.prometheus.exporters.node.enable = true;` writes one or both of these lines to `/etc/passwd`:

```
:/var/empty:0::::
```

```
:/var/empty:/run/current-system/sw/bin/nologin
```

and causes NixOS to show

```
activating the configuration...
Argument "/run/current-system/sw/bin/nologin" isn't numeric in int at /nix/store/z9a0mg0qg4xhlih0wix950xgq285fbzh-update-users-groups.pl line 107.
Use of uninitialized value in join or string at /nix/store/z9a0mg0qg4xhlih0wix950xgq285fbzh-update-users-groups.pl line 252.
Use of uninitialized value in join or string at /nix/store/z9a0mg0qg4xhlih0wix950xgq285fbzh-update-users-groups.pl line 252.
Use of uninitialized value in join or string at /nix/store/z9a0mg0qg4xhlih0wix950xgq285fbzh-update-users-groups.pl line 252.
Use of uninitialized value in join or string at /nix/store/z9a0mg0qg4xhlih0wix950xgq285fbzh-update-users-groups.pl line 252.
```


**To Reproduce**
Steps to reproduce the behavior:
1. On NixOS master, set `services.prometheus.exporters.node.enable = true;` in configuration
2. `nixos-rebuild switch`
3. Observe bad line in `/etc/passwd` and warning from update-users-groups.pl

**Additional context**

I believe this regressed in #65810.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.69-hardened, NixOS, 19.09.git.4141df1 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

cc @WilliButz @cleverca22

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67874
