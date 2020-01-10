From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Various evil-related packages broken since the last ELPA bump
Date: Fri, 10 Jan 2020 18:03:22 +0000
Message-ID: <77455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77455
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Since 04c9af7d11967501a8a1987a2bb30755d0e776b3, various evil-related packages fail to compile with errors such as:

```
In toplevel form:
evil-magit.el:51:1:Error: Wrong type argument: number-or-marker-p, nil
Done (Total of 0 files compiled, 1 failed, 2 skipped)
Wrong type argument: number-or-marker-p, nil
```

Packages that fail for me:

* `evil-magit`
* `evil-mu4e`
* `evil-org`

Steps to reproduce the behavior:
1. Use 04c9af7d11967501a8a1987a2bb30755d0e776b3 (or later)
2. Attempt to use emacs with one of these packages

**Expected behavior**

Successful compilation.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.94, NixOS, 20.03pre208862.e116b4b331b (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-20.03pre208862.e116b4b331b, nixos-unstable-20.03pre205837.f2b55f28271"`
 - channels(daniel): `""`
 - nixpkgs: `/home/daniel/git/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: emacsPackagesNgGen
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77455
