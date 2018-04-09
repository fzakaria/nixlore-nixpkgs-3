From: "kstenerud" <kstenerud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-env uses a ton of memory
Date: Mon, 09 Apr 2018 07:56:37 +0000
Message-ID: <38635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38635
X-GitHub-Login: kstenerud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

nix-env uses so much memory that it fails on allocation when querying packages; far more than should be for a simple package manager.

### Steps to reproduce

On a system with 2gb or less:

    [demo@nixos:~]$ nix-env -qa
    GC Warning: Out of memory - trying to allocate requested amount (336 bytes)...
    GC Warning: Header allocation failed: dropping block
    GC Warning: Failed to expand heap by 8388608 bytes
    GC Warning: Failed to expand heap by 65536 bytes
    GC Warning: Out of Memory! Heap size: 736 MiB. Returning NULL!
    error: out of memory

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`                                                                                                                                                                        
 - host os: `Linux 4.14.32, NixOS, 18.03.131807.489a14add9a (Impala)`                                                                                                                              
 - multi-user?: `yes`                                                                                                                                                                              
 - sandbox: `no`                                                                                                                                                                                   
 - version: `nix-env (Nix) 2.0`                                                                                                                                                                    
 - channels(demo): `"nixpkgs-18.09pre134800.e42ae4e586c"`                                                                                                                                          
 - channels(root): `"nixos-18.03.131807.489a14add9a"`                                                                                                                                              
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38635
