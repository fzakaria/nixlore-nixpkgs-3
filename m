From: "mightybyte" <mightybyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nix commands randomly giving "error: opening file '[': No such file or directory"
Date: Thu, 19 Jul 2018 02:29:37 +0000
Message-ID: <43796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43796
X-GitHub-Login: mightybyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When I enable nix.sshServe in my `configuration.nix`, I start getting the following error:

    error: opening file '[': No such file or directory

I get this error when I run `nixos-rebuild switch` and also when I do `nix-env -i ...`.

### Steps to reproduce

Add the following to `configuration.nix`:

```
    nix.sshServe = {
      enable = true;
      keys = [
        "ssh-rsa ..."
      ];
    };
```

Then run `nixos-rebuild switch`.

Now run `nix-env -i ripgrep` (or some other package that you haven't installed)
Alternatively you could make another innocuous change to `configuration.nix` and you should get the same error when you do `nixos-rebuild switch`.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.32, NixOS, 18.03.131792.becbe4dbe16 (Impala)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43796
