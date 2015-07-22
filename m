From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zc_buildout_nix: 2.2.1 -> 2.4.0 | fix to prefer "system" packages
Date: Wed, 22 Jul 2015 17:39:14 +0000
Message-ID: <8950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8950
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cillianderoiste promised to review this

This updates zc.buildout from 2.2.1 to 2.4.0 and changes the patch to simply pick existing "system" distributions instead of buildout installed ones. Developed packages are always used from buildout. In practice, when buildout-nix is run within a Python environment with some required packages, buildout will generate scripts with /nix/store paths. No more symlinks.

For, example, if I want to build package requiring Pillow, lxml and python-ldap, I can use those from nix (with installing the rest with buildout) by the following default.nix
```
with import <nixpkgs> {}; {
  myEnv = stdenv.mkDerivation {
    name = "myEnv";
    buildInputs = [
      pythonPackages.ldap
      pythonPackages.lxml
      pythonPackages.pillow
      pythonPackages.readline
      pythonPackages.zc_buildout_nix
    ];
    shellHook = ''
      export SSL_CERT_FILE=~/.nix-profile/etc/ca-bundle.crt
    '';
  };
}
```
and
```
nix-shell --run buildout-nix
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8950
base-commit: 90de4aecf252976f4ab17c5de4f50f2e8d0e7340
