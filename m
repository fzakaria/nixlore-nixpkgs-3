From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chrootenv: breaks when root contains broken symlink
Date: Wed, 27 Dec 2017 12:29:30 +0000
Message-ID: <33106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33106
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Steam no longer launches.
Reverting the changes introduced in #31182 and #32899 fixes the issue.

### Steps to reproduce
```
❯ $(nix-build '<nixpkgs>' -A steam)/bin/steam
/nix/store/iqh6if4haz9x510q0166mz0k55z26k8l-chrootenv:chrootenv.c:59: stat(/result): No such file or directory
/nix/store/iqh6if4haz9x510q0166mz0k55z26k8l-chrootenv:chrootenv.c:132: nftw(/tmp/chrootenvKFDgfE): Directory not empty
```
## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.71, NixOS, 18.03.git.ade98dc (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.12pre5810_5d5b931f`
 - channels(root): `""`
 - channels(sarah): `""`
 - nixpkgs: `/home/sarah/src/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33106
