From: "rowhit" <rowhit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Shake library not installed with GHC
Date: Tue, 13 Nov 2018 23:51:19 +0000
Message-ID: <50335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50335
X-GitHub-Login: rowhit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Unable to run shake installed using nixpkgs.

### Steps to reproduce
- Installing shake and ghc
```bash
nix-env -f '<nixpkgs>' -iA haskellPackages.shake haskellPackages.ghc
installing 'shake-0.16.4'
installing 'ghc-8.4.4'
 /projects/ry-shake_buildtool-20181110/var/lib/shake_demo-20181113 ?                                                                    
```
- Running shake
```bash
shake --demo
# ERROR
% Welcome to the Shake v0.16.4 demo mode!
% Detecting machine configuration... done
% You don't have the 'shake' library installed with GHC, which is required to run the demo.
```
## Technical details
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```bash
nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/06ix6l8hb9962x5y90hv9lhvd22v0ra2-nix-info
copying path '/nix/store/06ix6l8hb9962x5y90hv9lhvd22v0ra2-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-38-generic, Ubuntu, 18.04.1 LTS (Bionic Beaver)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.3`
 - channels(rowhit): `"nixpkgs-19.03pre158005.32340793aaf, nixpkgs1803-18.03.133361.21b7f59ae12, nixpkgs1809-18.09.1228.a4c4cbb613c"`
 - nixpkgs: `/home/rowhit/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50335
