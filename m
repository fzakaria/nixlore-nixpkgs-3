From: "caadar" <caadar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Netpbm: CVE-2005-2471 not treated
Date: Sat, 07 Dec 2019 12:34:33 +0000
Message-ID: <75153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75153
X-GitHub-Login: caadar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
postPatch hook is failed for nixpkgs.netpbm, so ```-DSAFER``` not substituted by ```-DPARANOIDSAFER``` and CVE-2005-2471, mentioned in the default.nix, not treated.

**To Reproduce**
Steps to reproduce the behavior:
``` nix log nixpkgs.netpbm | head ```

Output:
```
patching sources
substituteStream(): WARNING: pattern '"-DSAFER"' doesn't match anything in file 'converter/other/pstopnm.c'
```

**Expected behavior**
postPatch hook successfully executed at the end of the patch phase.

**Additional context**
Seems default.nix should contain ```-dSAFER``` instead of ```-DSAFER``` and
```-dPARANOIDSAFER``` instead of ```-DPARANOIDSAFER```?

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.87, NixOS, 20.03.git.3140fa8 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(user): `""`
 - channels(root): `""`
 - nixpkgs: `/home/user/src/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75153
