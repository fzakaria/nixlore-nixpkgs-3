From: "neumantm" <neumantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.gitlab crash with external db
Date: Tue, 07 Jan 2020 22:10:45 +0000
Message-ID: <77285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77285
X-GitHub-Login: neumantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using services.gitlab with an external database (using databaseHost) the service gitlab does not start properly and crashes with the error "FATAL:  no pg_hba.conf entry for host <ip address of first network interface of this machine>, user "gitlab", database "gitlab", SSL off"

**To Reproduce**
Steps to reproduce the behavior:
1. Setup gitlab using the attached config.
2. nixos-rebuild and reboot
3. systemctl status gitlab

**Expected behavior**
I expect gitlab to start normally using the configured database host.

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.91, NixOS, 19.09.1682.bfdae0860e4 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.1682.bfdae0860e4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information: (dunno what to enter
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77285
