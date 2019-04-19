From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Removes zfs from only the "new_kernel" installer variants
Date: Fri, 19 Apr 2019 02:11:00 +0000
Message-ID: <59863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59863
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #58959.

This was tested using [this patch to neuter the zfs kernel module](https://gist.github.com/6df53f5e07776199e8e5a2daf4c83b83).

```
nix-build nixos/release-combined.nix -A nixos.iso_minimal_new_kernel.x86_64-linux
```

and on aarch64

```
nix-build nixos/release-combined.nix -A nixos.iso_minimal_new_kernel.aarch64-linux
```

* * *

I wasn't able to think of an elegant way to reduce the duplication of the list of supported filesystems. Referencing to a configured value within the module system is an infinite recursion.  The only way I thought of is a bit ugly, is through having the list in a `.nix` file which would be imported (and filtered as needed). This would have made one bizarro file which would live within the other module files, but couldn't be added to `imports`.

Any inputs on ways to remove the mostly duplicated list?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/59863
base-commit: 8c881a1bb56926f2aaf2d413c93be9b821e40534
