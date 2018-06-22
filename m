From: "kliu128" <kliu128@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: MultiMC v0.6.2 fails to build with Qt 5.11
Date: Fri, 22 Jun 2018 17:25:58 +0000
Message-ID: <42387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42387
X-GitHub-Login: kliu128
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Errors with: `Unknown CMake command "qt5_use_modules".`

This error has already been fixed in `develop` by https://github.com/MultiMC/MultiMC5/commit/4d68c1b509cd289e9f02cbf258e69f2539349029. (See also MultiMC/MultiMC5#2291.) MultiMC successfully builds if you set the version to develop:

```nix
  src = fetchFromGitHub {
    owner = "MultiMC";
    repo = "MultiMC5";
    rev = "19bb50b872da2702b8e0b65f3f7b6b54c1c5b071";
    sha256 = "01frkk2klm1axr7ywnj23ikxn5pkgj8q6w8vqbslsvmh8bni8rk0";
    fetchSubmodules = true;
  };
```

### Steps to reproduce

Attempt to build MultiMC.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.17.2, NixOS, 18.09.git.403c947 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `""`
 - nixpkgs: `/etc/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42387
