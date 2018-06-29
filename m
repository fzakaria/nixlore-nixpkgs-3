From: "Targuinia" <Targuinia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot set Elvish shell as login shell
Date: Fri, 29 Jun 2018 12:29:09 +0000
Message-ID: <42764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42764
X-GitHub-Login: Targuinia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When setting the login shell to elvish in configuration.nix, I get the error: `error: /nix/store/fw7gq9fwhbj1kykhgykkpl64dizzllyf-elvish-0.11-bin is not a shell package`

Output with --show-trace
```
~/.git-configs
❱ sudo nixos-rebuild --show-trace switch
warning: Nix search path entry '$HOME/.nix-defexpr/channels' does not exist, ignoring
building Nix...
warning: Nix search path entry '$HOME/.nix-defexpr/channels' does not exist, ignoring
warning: Nix search path entry '$HOME/.nix-defexpr/channels' does not exist, ignoring
warning: Nix search path entry '$HOME/.nix-defexpr/channels' does not exist, ignoring
building the system configuration...
warning: Nix search path entry '$HOME/.nix-defexpr/channels' does not exist, ignoring
error: while evaluating the attribute 'activationScript' of the derivation 'nixos-system-rens-pc-nixos-18.09pre144558.b7c97e6267b' at /nix/store/7xqi0ahj5z666qqzjz7w41isasfk5clh-nixos/nixos/pkgs/stdenv/generic/make-derivation.nix:170:11:
while evaluating the attribute 'system.activationScripts.script' at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/activation-script.nix:62:9:
while evaluating 'textClosureMap' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/strings-with-deps.nix:70:35, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/activation-script.nix:83:18:
while evaluating 'id' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/trivial.nix:46:8, called from undefined position:
while evaluating the attribute 'text' at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/activation-script.nix:9:5:
while evaluating the attribute 'text' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/strings-with-deps.nix:77:38:
while evaluating the attribute 'text' of the derivation 'users-groups.json' at /nix/store/7xqi0ahj5z666qqzjz7w41isasfk5clh-nixos/nixos/pkgs/stdenv/generic/make-derivation.nix:170:11:
while evaluating 'toShellPath' at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/lib/utils.nix:21:17, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/config/users-groups.nix:389:17:
/nix/store/fw7gq9fwhbj1kykhgykkpl64dizzllyf-elvish-0.11-bin is not a shell package
Exception: sudo exited with 1
[tty], line 1: sudo nixos-rebuild --show-trace switch
```
Normally, you can add `/bin/elvish` to `/etc/shells`, then `chsh -s /bin/elvish`, but this doesn't work in NixOS.

### Steps to reproduce
I set `users.users.<name>.shell = pkgs.elvish;`.
Then do a rebuild `sudo nixos-rebuild switch`.
With `pkgs.fish` or `pkgs.bash` this works fine.

## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.52, NixOS, 18.09pre144558.b7c97e6267b (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos"`
 - channels(rensk): `"nixos-18.09pre144558.b7c97e6267b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42764
