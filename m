From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tinc: Service fails to restart on host configuration changes
Date: Sat, 10 Aug 2019 11:40:29 +0000
Message-ID: <66431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66431
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When modifying a host configuration in ones `services.tinc` config (stored in `/etc/tinc/<name>/hosts`), the relevant tinc service does not restart. This is because only the main `tinc.conf` has been added to `restartTriggers`.

[This post](https://github.com/NixOS/nixpkgs/pull/27660#issuecomment-321419593) appears to include a solution, but has not actually been merged into nixpkgs for some reason that is unclear to me. (cc @volth)

**To Reproduce**
Steps to reproduce the behavior:
1. Create a `services.tinc` network.
2. Rebuild/deploy system.
3. Change configuration for one specific host in `hosts`.
4. Rebuild/deploy system again. Tinc service fails to restart/reload.

**Expected behavior**

Tinc service should restart/reload on host configuration changes.

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.56, NixOS, 19.03.173251.56d94c8c69f (Koi)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.173251.56d94c8c69f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: services.tinc
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66431
