From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fileSystems.<name>.autoFormat doesn't work for certain fsType's without specifying formatOptions
Date: Sat, 09 Sep 2017 05:30:09 +0000
Message-ID: <29140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29140
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The format script that is generated when specifying `fileSystems.<name>.autoFormat = true` by default doesn't pass the mkfs options that are needed for non-interactive format for certain filesystems (`jfs`, `reiserfs`). At least for `jfs`, this prevents the format from completing, and leaves the system in unbootable state (it drops to emergency mode).

This can be quite frustrating, and can take a while to figure out (especially if the system in question is something like nixops-deployed VPS without a root password). The `autoFormat` option should "just work" (at least, for a fresh, unformatted volume), and not require the admin to discover the `-q` option of `mkfs.jfs`/`mkfs.reiserfs` and write it in `formatOptions`.

### Steps to reproduce

Add a blank volume/partition to the machine, and use it for a `jfs` filesystem with `autoFormat`:
```
  fileSystems."/vol/aux" = {
    device = "/dev/vdb";
    fsType = "jfs";
    autoFormat = true;
  };
```
## Technical details

* System: 17.03.1775.56da88a298 (Gorilla)
* Nix version: nix-env (Nix) 1.11.13
* Nixpkgs version: "17.03.1775.56da88a298"
* Sandboxing enabled: no

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29140
