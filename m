From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to build OVA image; failed attempt to change modification time.
Date: Tue, 27 Mar 2018 17:24:01 +0000
Message-ID: <37923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37923
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When trying to build an OVA image on `nixos-17.09`, the procedure seems to fail, when certain packages are in the closure. The error is repeatable on my system and issues the following error:
```

copying closure closure to /tmp/nix-build-nixos-ova-17.09.git.d16ffa1-x86_64-linux.drv-0/root...
...
warning: the group 'root' specified in 'build-users-group' does not exist
error: changing modification time of '/nix/store/cp3cxn5rgk56l9wi21d2byd3s9jpidna-python3.6-msgpack-python-0.4.7/lib/python3.6/site-packages/msgpack/__pycache__': Operation not permitted
builder for ‘/nix/store/dn82qprrhvxgad5z12jlfgyn4hw3d9vq-nixos-ova-17.09.git.d16ffa1-x86_64-linux.drv’ failed with exit code 1
error: build of ‘/nix/store/dn82qprrhvxgad5z12jlfgyn4hw3d9vq-nixos-ova-17.09.git.d16ffa1-x86_64-linux.drv’ failed

```
This might be related to #28768, but I understand the issue not enough to provide a fix.

### Steps to reproduce

Copy the following code to `reproduce-ova-fail.nix`:
```nix
{ nixpkgs ? <nixpkgs> }:

let
  pkgs = import nixpkgs {};

  imageModule = {
    imports = [ "${nixpkgs}/nixos/modules/virtualisation/virtualbox-image.nix" ];
    virtualbox.baseImageSize = 30 * 1024;
    environment.systemPackages = with pkgs;[
      python36Packages.msgpack
    ];
  };

in
{
  virtualbox-image = ((import "${nixpkgs}/nixos/lib/eval-config.nix" {
    system = "x86_64-linux";
    modules = [
      imageModule
    ];
  }).config.system.build.virtualBoxOVA);
}
```
Then build it with
```bash
nix-build reproduce-ova-fail.nix -I nixpkgs=/path/to/nixpkgs/on/nixos-17.09
```
This should result in the error message showed above.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.86, NixOS, 17.09.git.8b54eb7 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - nixpkgs: `/home/justin/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37923
