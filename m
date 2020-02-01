From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.btrfs.autoScrub: running scrub prevents system shutdown
Date: Sat, 01 Feb 2020 14:54:19 +0000
Message-ID: <79017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79017
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When the filesystem scrubbing service configured via `services.btrfs.autoScrub` is running, the system cannot shutdown until the scrubbing is completed.

**To Reproduce**
Steps to reproduce the behavior:
1. enable the autoscrub server on some Btrfs file system, e.g. by
  ```nix
  services.btrfs.autoScrub = {enable = true; fileSystems = [ "/" ];};
  ```
2. start the resulting service, e.g. `systemctl start btrfs-scrub-.service`
3. shutdown the system: `systemctl poweroff`
4. observe that the system only shuts down once the scrub has finished

**Expected behavior**

The scrub should be aborted properly when the system needs to shut down.

**Potential solution**

By default, running services are stopped by a SIGTERM, but apparently the btrfs scrubbing doesn't react to that.
We need to introduce a custom `ExecStop=btrfs scrub cancel <Mountpoint>` into the service definition.

This approach still needs to tested properly though.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.98, NixOS, 19.09.1970.6d9a4a615ee (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"home-manager-19.09, nixos-19.09.1970.6d9a4a615ee, nixos-unstable-20.03pre210639.e59dcf8ccec"`
 - channels(user): `"home-manager-19.09"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
- tasks/filesystems/btrfs.nix
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79017
