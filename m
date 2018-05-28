From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.tensorflow is broken.
Date: Mon, 28 May 2018 05:20:47 +0000
Message-ID: <41163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41163
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
` nix-shell -p python3Packages.tensorflow` failed with errors

example: 
~~~~
ERROR: /tmp/nix-build-tensorflow-build-1.5.0.drv-0/output/external/jpeg/BUILD:122:12: Illegal ambiguous match on configurable attribute "deps" in @jpeg//:jpeg:                                       
@jpeg//:k8                                                                                                                                                                                            
@jpeg//:armeabi-v7a
Multiple matches are not allowed unless one is unambiguously more specialized.
~~~~

### Steps to reproduce

~~~~
$ nix-shell -I nixpkgs="https://github.com/NixOS/nixpkgs/archive/master.tar.gz" -p python3Packages.tensorflow 2>&1 | tee log.txt
~~~~

[log.txt](https://github.com/NixOS/nixpkgs/files/2043658/log.txt)

## Technical details

 - system: `"x86_64-linux"`                                                                                                                                                                           
 - host os: `Linux 4.14.41, NixOS, 18.09pre-git (Jellyfish)`                                                                                                                                          
 - multi-user?: `yes`                                                                                                                                                                                 
 - sandbox: `no`                                                                                                                                                                                      
 - version: `nix-env (Nix) 2.0.2`                                                                                                                                                                     
 - channels(root): `"nixos-18.09pre139651.6db7f92cc2a"`                                                                                                                                               
 - channels(wizzup): `""`                                                                                                                                                                             
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41163
