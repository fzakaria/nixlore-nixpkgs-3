From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mounting the nix store on /nix/ fails but /nix works
Date: Fri, 31 Jan 2020 11:34:24 +0000
Message-ID: <78951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78951
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

I have a separate  /nix/ ZFS dataset whose mountpoint I declare in my NixOS config.

However when I try to boot that system, it mounts the root dataset, tries to read something out of the nix store (before it's mounted) and fails, prompting me to reboot or ignore.

```Nix
  fileSystems."/nix" = {
    device = "Rpool/R/nix";
    fsType = "zfs";
  };
```

works but

```Nix
  fileSystems."/nix/" = {
    device = "Rpool/R/nix";
    fsType = "zfs";
  };
```
doesn't.

**To Reproduce**
Steps to reproduce the behavior:
1. Have a separate ZFS dataset for /nix/
2. Try to mount it on /nix and /nix/ respectively
3. Observe that /nix gets mounted before anything is read from the nix store while /nix/ isn't

**Expected behavior**
A clear and concise description of what you expected to happen.

It should behave the same, no matter the trailing slash.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.98, NixOS, 19.09.1970.6d9a4a615ee (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-19.09.1970.6d9a4a615ee"`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/78951
