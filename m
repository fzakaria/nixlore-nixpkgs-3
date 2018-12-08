From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: immutable user creation yields bad ownership
Date: Sat, 08 Dec 2018 01:16:53 +0000
Message-ID: <51685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51685
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When I add the following to my `coniguration.nix` and rebuild:

```
  security.sudo.wheelNeedsPassword = false;
  users.mutableUsers = false;
  users.users.nixos = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" ];
    home = "/home/nixos";
    description = "Default system user";
    openssh.authorizedKeys.keys = ["ssh-rsa blah"];
  };
  users.users.brandon = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" ];
    home = "/home/brandon";
    description = "Default system user";
    openssh.authorizedKeys.keys = ["ssh-rsa  blah"];
  };

```
Before that, `nixos` was just a mutable user with password set.

I get this error after logging in as `brandon`:

```
WARNING: bad ownership on /nix/var/nix/profiles/per-user/brandon
WARNING: bad ownership on /nix/var/nix/gcroots/per-user/brandon
```

Indeed these directories are owned by `nixos:users` instead of `brandon:users`. Easy to fix manually but odd.

### Steps to reproduce

Not 100% sure the above details are all that is needed, but I don't know what else is needed. If a NixOS dev wants to try this out, I'm happy to provide access to a virtual machine for a while.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.83, NixOS, 18.03.133381.a18112a7e8f (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(nixos): `""`
 - channels(root): `"nixos-18.03.133381.a18112a7e8f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51685
