From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Doc: example dont work in 15.17.1.4. Including a derivation using callPackage
Date: Mon, 28 Oct 2019 14:40:14 +0000
Message-ID: <72167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72167
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I just copied the code and put it into `nixpkgs.overlays`.

Build fails.

**To Reproduce**
Steps to reproduce the behavior:

packages/toolz/default.nix
```
{ lib, buildPythonPackage }:

buildPythonPackage rec {
  pname = "toolz";
  version = "0.7.4";

  src = fetchPypi {
    inherit pname version;
    sha256 = "43c2c9e5e7a16b6c88ba3088a9bfc82f7db8e13378be7c78d6c14a5f8ed05afd";
  };

  meta = with lib; {
    homepage = "https://github.com/pytoolz/toolz/";
    description = "List processing tools and functional utilities";
    license = licenses.bsd3;
    maintainers = with maintainers; [ fridh ];
  };
}
```

configuration.nix
```
...
  nixpkgs.overlays = [
  (self: super:
  {
    toolz = super.callPackage ../../packages/toolz {
      buildPythonPackage = super.python35Packages.buildPythonPackage;
    };
  }
  )];
...
  environment.systemPackages = with pkgs; [ toolz ];
```

```
[root@ethmoid:~]# nixos-rebuild switch
building Nix...
building the system configuration...
trace: Default desktop manager (pantheon) not found at evaluation time.
These are the known valid session names:
  services.xserver.desktopManager.default = "none";
It's also possible the default can be found in one of these packages:
  elementary-session-settings-5.0.3

error: undefined variable 'fetchPypi' at /root/nixos-config/packages/toolz/default.nix:7:9
(use '--show-trace' to show detailed location information)
```

when i define fetchPypi in the package like:
```
{ lib, fetchPypi, buildPythonPackage }:
```
I get this error:

```
error: anonymous function at /root/nixos-config/packages/toolz/default.nix:1:1 called without required argument 'fetchPypi', at /nix/store/c8gsa6n8lb62xsjkidhivx01a1iyz1y4-nixos-19.09.907.f6dac808387/nixos/lib/customisation.nix:69:12
(use '--show-trace' to show detailed location information)
```

Why is that missing in this context? That is not a problem with fetchurl! It is done exactly like this in nixpkgs https://github.com/NixOS/nixpkgs/blob/5102201ba4f22e6d91e5a13d9b1e89eb4b8e4eb5/pkgs/development/python-modules/poetry/glob2.nix.

In the documentation it says: "We now call this function using callPackage in the definition of our environment". Please add a filename and command, how to build the package. I might doing it wrong because the documentation is not detailed enough here.

**Expected behavior**
Package get's build and installed.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.80, NixOS, 19.09.907.f6dac808387 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.907.f6dac808387, nixos-hardware, nixos-unstable-20.03pre197685.f35f0880f2c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72167
