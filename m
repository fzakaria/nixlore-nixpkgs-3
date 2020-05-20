From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [20.03] Anbox session manager fails to create container because of LXC bug
Date: Wed, 20 May 2020 13:27:25 +0000
Message-ID: <88430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88430
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

When you try to run the session-manager, the container-manager fails to create the container. Anbox itself does not provide any useful info when errors occur but after you find out where tf it logs to after an hour or two, you can scour `/var/lib/anbox/logs/container.log` for an error:
```
cgfsng - cgroups/cgfsng.c:__do_cgroup_enter:1500 - No space left on device - Failed to enter cgroup "/sys/fs/cgroup/cpuset//lxc.monitor/default/cgroup.procs"
```
**To Reproduce**
Steps to reproduce the behavior:
1. Be on 20.03
2. `virtualisation.anbox.enable = true;`
3. `anbox session-manager`

**Expected behavior**
A clear and concise description of what you expected to happen.

It should run the session-manager.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

This bug has been fixed in https://github.com/lxc/lxc/commit/b31d62b847a3ee013613795094cce4acc12345ef but this fix just barely didn't make it into lxc-3.2.1 which 20.03 is currently on.
lxc-4.0.0 is the first release with the fix and Anbox works in nixos-unstable because it has lxc-4.0.2.

**Notify maintainers**

@fpletz @edwtjo

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.41, NixOS, 20.03.1917.82b5f87fcc7 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.03.1917.82b5f87fcc7, nixos-beta-20.03.1917.82b5f87fcc7, nixos-stable-19.09.2501.31dcaa5eb67, nixos-unstable-20.09pre226148.0f5ce2fac0c"`
 - channels(atemu): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
 - services.virtualisation.anbox
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/88430
