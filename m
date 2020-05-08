From: "glasserc" <glasserc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mount points are not created automatically on `nixos-rebuild switch`
Date: Fri, 08 May 2020 19:02:40 +0000
Message-ID: <87291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87291
X-GitHub-Login: glasserc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The documentation in https://nixos.org/nixos/manual/#ch-file-systems says that "Mount points are created automatically if they don’t already exist." However, they do not appear to be created on `nixos-rebuild switch`. (Maybe they are created at some other time or on reboot.)

**To Reproduce**
I wanted to access my NAS over NFS so I added this to my `configuration.nix`:

```
   fileSystems."/mnt/taos/backups" = {
    device = "taos.local:/volume1/backups";
    fsType = "nfs";
    options = [ "noauto" "intr" "norelatime" "noatime" ];
  };
```

Then, `sudo nixos-rebuild switch`.

Then, `mount /mnt/taos/backups`.

**Expected behavior**
A successful NFS mount.

**Actual behavior**
```
> sudo mount /mnt/taos/backups
[sudo] password for ethan: 
mount.nfs: mount point /mnt/taos/backups does not exist
```

**Additional context**
This line in the docs goes back to 2013 (https://github.com/NixOS/nixpkgs/commit/454e3477b6561e89a6b5cf98be1a6bcf6623e7af). I found https://github.com/NixOS/nixpkgs/commit/440b793a5b8fcd5250229ce9821e50a6f1065063#diff-221418a23a1340820bbec53797dbf70b which explains that systemd creates mount points automatically. Maybe I am mounting the filesystem wrong somehow?

**Notify maintainers**
`filesystems.nix` does not appear to have a `maintainers` attribute.. @flokli ?

**Metadata**
```
> nix-shell -p nix-info --run "nix-info -m"                                  ~
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/hzrq5ccamfkwdkl9gqqsh3ryprzvs044-bash-interactive-4.4-p23-dev
copying path '/nix/store/hzrq5ccamfkwdkl9gqqsh3ryprzvs044-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.30, NixOS, 20.03.1782.210d8624ac4 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(ethan): `""`
 - channels(root): `"nixos-20.03.1782.210d8624ac4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87291
