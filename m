From: "cmacrae" <cmacrae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: security.sudo.extraRules doesn't work correctly
Date: Mon, 25 Mar 2019 16:10:11 +0000
Message-ID: <58276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58276
X-GitHub-Login: cmacrae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When using `security.sudo.extraRules` to generate a `sudo` expression, its result; although correct, is ineffective (I think due to its position in the `/etc/sudoers` file).

The *exact* same resulting `sudo` expression can be implemented using `security.sudo.extraConfig` and works as expected.  

The only difference between the two is:  
- When `extraRules` is used, its resulting `sudo` expression is placed *before* the following line in `/etc/sudoers`
- When `extraConfig` is used, its resulting `sudo` expression is placed *after* the following line in `/etc/sudoers`
```
%wheel	ALL=(ALL:ALL)	SETENV: ALL
```

### Steps to reproduce
As a user in the `wheel` group:  

#### Using `extraRules`
1. Generate a `NOPASSWD` `sudo` expression to run `whoami` as `root` for any user in the `wheel` group, *using extraRules*:  
```nix
  security.sudo.enable = true;
  security.sudo.extraRules = [{
    runAs = "root";
    groups = [ "wheel" ];
    commands = [{
      command = "/run/current-system/sw/bin/whoami";
      options = [ "NOPASSWD" ];
    }];
  }];
```
2. Evaluate and switch to the new build with `sudo nixos-rebuild switch`
3. Ensure your `sudo` session is absent with `sudo -k`
4. Try and run `sudo whomi` - according to the `sudo` expression in place, you should not have to enter a password. However, you should find that you *are* prompted for a password

#### Using `extraConfig`
1. Now take the exact `whoami` `sudo` expression generated from the last step (copy from `/etc/sudoers`)
2. Replace your `security.sudo.extraRules` expression with a `security.sudo.extraConfig` expression with the rule:
```nix
  security.sudo.extraConfig = ''
    %wheel	ALL=(root)	NOPASSWD: /run/current-system/sw/bin/whoami
  '';
```
3. Evaluate and switch to the new build with `sudo nixos-rebuild switch`
4. Ensure your `sudo` session is absent with `sudo -k`
5. Try and run `sudo whoami`, you should see `root` returned to stdout, without being prompted for a password, *as expected*.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 5.0.3, NixOS, 19.09pre173166.373488e6f4c (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.09pre173166.373488e6f4c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58276
