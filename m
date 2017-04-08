From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LLD linker does not have required nixpkgs wrapper script and flags
Date: Sat, 08 Apr 2017 15:25:30 +0000
Message-ID: <24744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24744
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently using the `lld` linker in nix doesn't work correctly.

Executables that it produces have entries in `lld` being `not found` (rpaths are missing).

That's because `ld` and `gold` have wrappers that do the following:

https://github.com/NixOS/nixpkgs/blob/593b46fd1dcbbd0e963e9aee13d738ae6bdb3d08/pkgs/build-support/cc-wrapper/ld-wrapper.sh#L133

```
 # First, find all -L... switches.

    # Second, for each directory in the library search path (-L...),
    # see if it contains a dynamic library used by a -l... flag.  If
    # so, add the directory to the rpath.
```

But `lld` currently doesn't have such a wrapper.

(I found this via See also https://github.com/NixOS/nixpkgs/pull/24692#issuecomment-292690266.)

Also [this type of patch or setting to `--enable-new-dtags`](https://github.com/NixOS/nixpkgs/blob/4c0d7da1837356047aabfed4661daf4307821b75/pkgs/development/tools/misc/binutils/default.nix#L18-L21) will likely be needed, and potentially other changes nixpkgs makes to `ld` and `gold`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24744
