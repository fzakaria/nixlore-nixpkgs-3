From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-generate-config can write incorrect unionfs
Date: Tue, 20 Nov 2018 17:32:45 +0000
Message-ID: <50848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50848
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

As of NixOS 18.09 `nixos-generate-config` can write an incorrect unionfs mount when used on the livecd without `--root /mnt`

```
  fileSystems."/nix/store" =
    { device = "unionfs";
      fsType = "fuse.unionfs";
    };
```

Here is the whole thing: https://gist.github.com/cyounkins/7b56d15576935cda5102be46edf43c4f

### Steps to reproduce

1. Boot the livecd
2. `nixos-generate-config`
3. Observe the written hardware configuration

It should be incorrect to specify `device = "unionfs"` without union directories. Maybe we could also warn if we think the invocation is incorrect.

Some authors of the script: @edolstra @wizeman

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50848
