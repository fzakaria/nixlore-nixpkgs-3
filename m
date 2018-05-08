From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: warning: Nix search path entry '$HOME/.nix-defexpr/channels' does not exist, ignoring
Date: Tue, 08 May 2018 08:37:33 +0000
Message-ID: <40165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40165
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Recently I've got following warning when running `nixos-rebuild`. I can't remember change any configuration.

````
warning: Nix search path entry '$HOME/.nix-defexpr/channels' does not exist, ignoring
````

Despite it is just a warning, not a critical one, I still want to know how to fix it properly.

### Steps to reproduce
````
[wizzup@ ~]$ sudo nixos-rebuild switch
[sudo] password for wizzup:
warning: Nix search path entry '$HOME/.nix-defexpr/channels' does not exist, ignoring
building Nix...
warning: Nix search path entry '$HOME/.nix-defexpr/channels' does not exist, ignoring
warning: Nix search path entry '$HOME/.nix-defexpr/channels' does not exist, ignoring
warning: Nix search path entry '$HOME/.nix-defexpr/channels' does not exist, ignoring
building the system configuration...
warning: Nix search path entry '$HOME/.nix-defexpr/channels' does not exist, ignoring
updating GRUB 2 menu...
activating the configuration...
setting up /etc...
setting up tmpfiles
````

## Technical details
 - system: `"x86_64-linux"`                                                                                                                                                                           
 - host os: `Linux 4.14.39, NixOS, 18.09pre139319.1d9330d63a5 (Jellyfish)`                                                                                                                            
 - multi-user?: `yes`                                                                                                                                                                                 
 - sandbox: `no`                                                                                                                                                                                      
 - version: `nix-env (Nix) 2.0.2`                                                                                                                                                                     
 - channels(root): `"nixos-18.09pre139319.1d9330d63a5"`                                                                                                                                               
 - channels(wizzup): `""`                                                                                                                                                                             
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40165
