From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] amazon ec2 and ami fixes
Date: Wed, 28 Sep 2016 10:13:40 +0000
Message-ID: <19031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19031
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Launching EC2 instance from AMI image has a few problems, I fixed 3:
- I temporarily set 8.8.8.8 name server (it will be automagically set later to correct entries) so that nixos.org and cache domains are resolved during stage-2-init, that is rebuilding from user-data (nixos configuration)
  if 8.8.8.8 is not acceptable, we can use something like: `dig | grep SERVER: | awk -F# '{print $1}' | awk -F': ' '{print $2}'` which I found on some stack overflow post and it worked in my debugging process.
  Please advise on better solutions.
  PS: this fixes https://github.com/NixOS/nixpkgs/issues/19010
- set `NIX_PATH=nixpkgs=/path/to/nixpkgs:....` instead of `NIX_PATH=/path/to/nixpkgs:....` which fails because rebuild searches for `nixpkgs` folder in `/path/to/nixpkgs` which is non existant at least in latest master/unstable, prefixing nixpkgs path with `nixpkgs=` fixes this
- fetch meta-data on every boot, because at least `user-data` and `hostname` files can have dynamic content

Procedure to check:

temporarily change these variables to make build and upload process of AMI faster in the `./nixpkgs/nixos/maintainers/scripts/ec2/create-amis.sh`
```
types="hvm"
stores="ebs"
regions="eu-central-1"
```
then build and upload AMI
```
# dependencies of create-amis.sh
nix-env -iA awscli
nix-env -iA qemu
nix-env -iA ec2_api_tools
nix-env -iA jq

export AWS_ACCOUNT="#####"
export AWS_ACCESS_KEY_ID="##########"
export AWS_SECRET_ACCESS_KEY="###########"
export NIX_PATH="nixpkgs=/home/matejc/workarea/gatehub/ec2/nixpkgs"

./nixpkgs/nixos/maintainers/scripts/ec2/create-amis.sh
```
then launch instance with user-data:
```
### https://github.com/matejc/nixpkgs/archive/aws-fixes.tar.gz nixos

{
  imports = [ <nixpkgs/nixos/modules/virtualisation/amazon-image.nix> ];
  ec2.hvm = true;
  security.sudo.wheelNeedsPassword = false;
  users.extraUsers.matejc =
    { createHome      = true;
      home            = "/home/matejc";
      description     = "Matej";
      extraGroups     = [ "wheel" ];
      useDefaultShell = true;
      openssh.authorizedKeys.keys = [
        "ssh-rsa ..."
      ];
    };
}
```
note: that `https://github.com/matejc/nixpkgs/archive/aws-fixes.tar.gz` points to `aws-fixes` branch, which is revision to this pull request.

things to check: at first boot at `stage-2-init` inside `journalctl -b` should be visible rebuild procedure, then stop the instance and change user data, lets say.. add `services.redis.enable = true;` and start the instance and after booting process is done you should have redis running.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19031
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
