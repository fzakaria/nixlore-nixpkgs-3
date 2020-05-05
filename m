From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fsBefore does not recognise one filesystem as depending on another filesystem in the case of bind mounts where the source of the bind mount is not itself a mount point
Date: Tue, 05 May 2020 16:17:07 +0000
Message-ID: <86955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86955
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
~~`stage-1.nix` generates a list of file systems that are needed for boot. This list is not topologically sorted, which leads to situations where the system won't boot because the file systems aren't mounted in the right order.~~

**Edit**: After looking at it for a while, it seems the real problem is that this function is too strict:
```nix
{
  # Check whenever `b` depends on `a` as a fileSystem
  fsBefore = a: b: a.mountPoint == b.device
                || hasPrefix "${a.mountPoint}${optionalString (!(hasSuffix "/" a.mountPoint)) "/"}" b.mountPoint;
}
```
I think it should be something like this instead:
```nix
{
  # Check whenever `b` depends on `a` as a fileSystem
  fsBefore = a: b: hasPrefix "${a.mountPoint}${optionalString (!(hasSuffix "/" a.mountPoint)) "/"}" b.device
                || hasPrefix "${a.mountPoint}${optionalString (!(hasSuffix "/" a.mountPoint)) "/"}" b.mountPoint;
}
```
**To Reproduce**
```nix
{
  fileSystems."/persist".device = "/dev/disk/by-uuid/whatever";
  fileSystems."/nix" = {
    device = "/persist/nix";
    fsType = "none";
    options = [ "bind" ];
  };
}
```
Because `/nix`comes before `/persist` alphabetically, it's mounted first (which fails). You can read the `initrd-fsinfo` file using:
1. `nixos-rebuild build`
2. `nix-store -qR ./result | grep initrd-linux`
3. `archivemount <result of last command>/initrd mnt`
4. `cat mnt/nix/store/*initrd-fsinfo*`

**Expected behavior**
The list of file systems to be topologically sorted.

**Additional context**
Originally found this while trying to try out root-on-tmpfs.

**Notify maintainers**
Couldn't find anyone.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.7, NixOS, 20.03.1619.ab3adfe1c76 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.03.1619.ab3adfe1c76, nixos-19.09-19.09.2477.a7ceb2536ab, nixos-unstable-20.09pre223023.fce7562cf46, nixos-unstable-small-20.09pre223385.3b00e78e63b"`
 - channels(jakob): `"nixpkgs-20.09pre221814.10100a97c89"`
 - nixpkgs: `/home/jakob/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: system/boot
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86955
