From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] Add overlays mechanism to Nixpkgs.
Date: Sat, 17 Dec 2016 19:42:26 +0000
Message-ID: <21243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21243
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch add a new argument to Nixpkgs default expression named "overlays".

By default, the value of the argument is either taken from the environment variable `NIXPKGS_OVERLAYS`,
or from the directory `~/.nixpkgs/overlays/`.  If the environment variable does not name a valid directory
then this mechanism would fallback on the home directory.  If the home directory does not exists it will
fallback on an empty list of overlays.

The overlays directory should contain the list of extra Nixpkgs stages which would be used to extend the
content of Nixpkgs, with additional set of packages.  The overlays, i-e directory, files, symbolic links
are used in alphabetical order.

The simplest overlay which extends Nixpkgs with nothing looks like:

```nix
self: super: {
}
```

More refined overlays can use `super` as the basis for building new packages, and `self` as a way to query
the final result of the fix-point.

An example of overlay which extends Nixpkgs with a small set of packages can be found at:
  https://github.com/nbp/nixpkgs-mozilla/blob/nixpkgs-overlay/moz-overlay.nix

To use this file, checkout the repository and add a symbolic link to
the `moz-overlay.nix` file in `~/.nixpkgs/overlays` directory.

###### Motivation

The goal of this patch is to provide an alternative to the `pkgs.overridePackages` function (#20927), which re-execute Nixpkgs fix-point with new inputs.  Instead, the alternative would be use Nixpkgs top-level function, with an `overlays` attribute which would be a list with the same argument as what is today the argument given to `pkgs.overridePackages`.

Thus, in addition to provide a useful extensible layer to Nixpkgs third parties, such as Mozilla, or any other company.  This would remove the existing leakage of Nixpkgs fix-point out of Nixpkgs.  This feature would also be nicer for the `security-updates` branch (#10851), as the overlays would be under the fix-point on which the patching mechanism works on.

###### Things done

- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21243
base-commit: 7c8d3aa21d420f5e1546d0021c2e950ac1ebf4c6
