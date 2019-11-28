From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: EMACSLOADPATH absurdly long; cljr-helm cannot build
Date: Thu, 28 Nov 2019 15:04:08 +0000
Message-ID: <74501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74501
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When trying to build `emacsPackages.cljr-helm`, the `mkdir` call fails with "Argument list too long". This apparently means the environment is too large.

Digging deeper, the value of [`EMACSLOADPATH`][] is around **138kb**, with _many_  duplicates.

The hooks appear to have been added multple times:

```
envHostHostHooks=([0]="ccWrapper_addCVars" [1]="bintoolsWrapper_addLDVars" [2]="addEmacsVars" [3]="addEmacsVars" [4]="addEmacsVars" [5]="addEmacsVars" [6]="addEmacsVars" [7]="addEmacsVars" [8]="addEmacsVars" [9]="addEmacsVars" [10]="addEmacsVars" [11]="addEmacsVars" [12]="addEmacsVars" [13]="addEmacsVars" [14]="addEmacsVars" [15]="addEmacsVars" [16]="addEmacsVars" [17]="addEmacsVars" [18]="addEmacsVars" [19]="addEmacsVars" [20]="addEmacsVars" [21]="addEmacsVars" [22]="addEmacsVars" [23]="addEmacsVars")
envHostTargetHooks=([0]="ccWrapper_addCVars" [1]="bintoolsWrapper_addLDVars" [2]="addEmacsVars" [3]="addEmacsVars" [4]="addEmacsVars" [5]="addEmacsVars" [6]="addEmacsVars" [7]="addEmacsVars" [8]="addEmacsVars" [9]="addEmacsVars" [10]="addEmacsVars" [11]="addEmacsVars" [12]="addEmacsVars" [13]="addEmacsVars" [14]="addEmacsVars" [15]="addEmacsVars" [16]="addEmacsVars" [17]="addEmacsVars" [18]="addEmacsVars" [19]="addEmacsVars" [20]="addEmacsVars" [21]="addEmacsVars" [22]="addEmacsVars" [23]="addEmacsVars")
envTargetTargetHooks=([0]="addEmacsVars" [1]="addEmacsVars" [2]="addEmacsVars" [3]="addEmacsVars" [4]="addEmacsVars" [5]="addEmacsVars" [6]="addEmacsVars" [7]="addEmacsVars" [8]="addEmacsVars" [9]="addEmacsVars" [10]="addEmacsVars" [11]="addEmacsVars" [12]="addEmacsVars" [13]="addEmacsVars" [14]="addEmacsVars" [15]="addEmacsVars" [16]="addEmacsVars" [17]="addEmacsVars" [18]="addEmacsVars" [19]="addEmacsVars" [20]="addEmacsVars" [21]="addEmacsVars")
```

I'm not sure where the duplicates should be suppressed.

[`EMACSLOADPATH`]: https://gist.githubusercontent.com/thefloweringash/2cf3c7d260ba5cc8d776846c2336c258/raw/ef46027f9dcd7cc5679a82ff797ce7b9b4ec75a2/env

**To Reproduce**

```sh
nix-build https://github.com/nixos/nixpkgs/archive/0ee0489d42e6f0df5991113caee6feae97bca057.tar.gz -A emacsPackages.cljr-helm
```



**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.11, NixOS, 20.03pre202088.e89b21504f3 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `"nixos-20.03pre202088.e89b21504f3"`
 - channels(lorne): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
 - emacsPackages.cljr-helm
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/74501
