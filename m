From: "marler8997" <marler8997@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot install packages with non-root user
Date: Wed, 26 Dec 2018 19:06:30 +0000
Message-ID: <52938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52938
X-GitHub-Login: marler8997
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On NixOS, cannot install packages with non-root user.  After boot, I logged in with my user which has this configuration:
```nix
{ config, pkgs, ... }:

{
  #
  # [snip]...
  #
  users.users.someUser = {
    isNormalUser = true;
    home = "/home/someUser";
    createHome = true;
    extraGroups = ["wheel" "networkmanager"];
  };
  #
  # [snip]...
  #
}
```
Then I run this:
```bash
$ nix-env -i hello
installing 'hello-2.10'
these paths will be fetched...
...
error: opening lock file '/nix/var/nix/profiles/default.lock': Permission denied
```

I also tried
```
source /etc/profile
```
And still get the same error.


### Steps to reproduce

Install NixOS on a VirtualBox VM.  Add the user using config above.  Reboot, login with new user and run `nix-env -i hello`.

## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.90, NixOS, 18.09.1799.b9fa31cea0e (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52938
