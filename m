From: "nyarly" <nyarly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Maven can't be used directly
Date: Mon, 08 Aug 2016 23:16:40 +0000
Message-ID: <17603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17603
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Using nixpkg.maven, the `mvn` command doesn't work - it cannot find java.lang by default.

Digging into this, the `mvn` wrapper sets a JAVA_HOME environment variable incorrectly.
### Steps to reproduce

What I'm doing (which is hardly minimal...) is:

`git clone git@github.com:HubSpot/Singularity.git`
create default.nix like:
```
{ pkgs ? import <nixpkgs> {} }:
let
  inherit (pkgs) stdenv maven;
in stdenv.mkDerivation {
  name = "singularity";
  src = ./.;
  buildInputs = [
    maven
  ];
}
```
```
nix-shell
mvn compile
```
Result is that the build fails pretty early with 'cannot find java.lang in classpath`

More directly, compare:
```
echo $JAVA_HOME
```
to
```
cat $(which mvn)
```
(note that the enviroment variable has an extra `lib/openjdk`
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
  NixOS: `16.03.847.8688c17 (Emu)`
- Nix version: (run `nix-env --version`)
  `nix-env (Nix) 1.11.2`
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
  `16.03.847.8688c17`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17603
