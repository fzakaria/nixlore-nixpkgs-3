From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LXC containers stop working after LXC upgrade due to hard-coded /nix/store paths
Date: Fri, 03 Jan 2020 01:01:01 +0000
Message-ID: <76853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76853
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When an LXC container is created, the path to `/nix/store/${hash}-lxc-3.2.1/share/config/common.conf` is hard-coded into `/var/lib/lxc/mycontainer/config`. After upgrading LXC and garbage-collecting the old version, that old `/nix/store` path no longer exists, so the container’s config file no longer parses, and the container can no longer be started or even destroyed.

**To Reproduce**

1. ```console
   $ sudo lxc-create -n mycontainer -t download -- -d alpine -r 3.11 -a amd64
   Setting up the GPG keyring
   Downloading the image index
   Downloading the rootfs
   Downloading the metadata
   The image cache is now ready
   Unpacking the rootfs
   
   ---
   You just created an Alpinelinux 3.11 x86_64 (20191230_13:00) container.
   
   $ sudo grep lxc.include /var/lib/lxc/mycontainer/config
   #lxc.include = /nix/store/782g87gsnh54sr14x4bh3zyh7mcqzr8b-lxc-3.2.1/share/lxc/config/nesting.conf
   lxc.include = /nix/store/782g87gsnh54sr14x4bh3zyh7mcqzr8b-lxc-3.2.1/share/lxc/config/common.conf
   ```
2. Upgrade LXC, and garbage-collect the old version.
3. ```console
   $ sudo lxc-start mycontainer
   lxc-start: mycontainer: parse.c: lxc_file_for_each_line_mmap: 100 No such file or directory - Failed to open file "/nix/store/782g87gsnh54sr14x4bh3zyh7mcqzr8b-lxc-3.2.1/share/lxc/config/common.conf"
   lxc-start: mycontainer: parse.c: lxc_file_for_each_line_mmap: 142 Failed to parse config file "/var/lib/lxc/mycontainer/config" at line "lxc.include = /nix/store/782g87gsnh54sr14x4bh3zyh7mcqzr8b-lxc-3.2.1/share/lxc/config/common.conf"
   Failed to load config for mycontainer
   lxc-start: mycontainer: tools/lxc_start.c: main: 263 Failed to create lxc_container
   
   $ sudo lxc-destroy mycontainer 
   lxc-destroy: mycontainer: parse.c: lxc_file_for_each_line_mmap: 100 No such file or directory - Failed to open file "/nix/store/782g87gsnh54sr14x4bh3zyh7mcqzr8b-lxc-3.2.1/share/lxc/config/common.conf"
   lxc-destroy: mycontainer: parse.c: lxc_file_for_each_line_mmap: 142 Failed to parse config file "/var/lib/lxc/mycontainer/config" at line "lxc.include = /nix/store/782g87gsnh54sr14x4bh3zyh7mcqzr8b-lxc-3.2.1/share/lxc/config/common.conf"
   Failed to load config for mycontainer
   lxc-destroy: mycontainer: tools/lxc_destroy.c: main: 231 System error loading container
   ```

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.6, NixOS, 20.03pre206632.b0bbacb5213 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `"nixos-20.03pre206632.b0bbacb5213"`
 - channels(anders): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: [lxc]
# a list of nixos modules affected by the problem
module: [virtualisation.lxc]
```

cc @fpletz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76853
