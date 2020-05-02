From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to build SciPy with lapack-reference
Date: Sat, 02 May 2020 21:25:58 +0000
Message-ID: <86613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86613
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
It's impossible to build SciPy (or NumPy) with netlib.org's BLAS currently using the new BLAS/LAPACK switching mechanism.

SciPy won't build and NumPy does not detect any BLAS/LAPACK.

**To Reproduce**
Steps to reproduce the behavior:
1. Pin yourself to `nixos-unstable-small` (rev: `3b00e78e63b6539369821660245cd579f6723b58"`, latest available at the moment.)
2. Switch using LAPACK/BLAS switching mechanism to `lapack-reference` (i.e. netlib.org)
3. Build: `python.withPackages (ps: [ps.numpy ps.scipy])`.

Quick `nix-shell` snippet:
```nix
let ourNixpkgs = 
  builtins.fetchGit {
  # Descriptive name to make the store path easier to identify
  name = "nixos-unstable-small-2020-05-02";
  url = "https://github.com/nixos/nixpkgs-channels/";
  # Commit hash for nixos-unstable as of 2020-05-02
  # `git ls-remote https://github.com/nixos/nixpkgs-channels nixos-unstable`
  ref = "refs/heads/nixos-unstable-small";
  rev = "3b00e78e63b6539369821660245cd579f6723b58";
};
in
{ blasProvider ? "openblasCompat"
, lapackProvider ? blasProvider
, pkgs ? import ourNixpkgs {
  config.allowUnfree = blasProvider == "mkl";
  overlays = [(self: super: {
      blas = super.blas.override {
        blasProvider = super.${blasProvider};
      };
      lapack = super.lapack.override {
        lapackProvider = super.${lapackProvider};
      };
    })];
}
, pythonPackageName ? "python3"
, python ? pkgs.${pythonPackageName}}:
rec {
  pythonDependencies = (python.withPackages
  (ps: [
    ps.numpy
    ps.scipy
  ]));

  shell = pkgs.mkShell {
    buildInputs = with pkgs; [
      pythonDependencies
    ];
  };
};
```

Now, you can test with `nix-shell $THE_FILE -A shell --argstr blasProvider "lapack-reference"`.

**Expected behavior**
An environment with SciPy/NumPy compiled against netlib.org's BLAS.

**Additional context**
Recent PRs have been made (#85799) notably to fix ongoing issues with BLAS, that might be a regression or this scenario has not been tested yet.

**Notify maintainers**
@matthewbauer @FRidh @bhipple (according to what I've seen on the PRs).

**Metadata**
(not really relevant but well, I follow instructions)
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.8-arch1-1, Arch Linux, noversion`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixpkgs-20.09pre221715.5f814bf9cc4"`
 - channels(raito): `"nixpkgs-20.09pre221715.5f814bf9cc4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

Maintainer information:
```yaml
attribute: lapack-reference
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86613
