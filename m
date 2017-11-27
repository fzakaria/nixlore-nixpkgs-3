From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SSH client not recognizing UID from host OS
Date: Mon, 27 Nov 2017 00:40:10 +0000
Message-ID: <32091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32091
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

This seems to be a new issue, where nixpkgs's ssh client no longer recognizes my user (after rebuilding my environment)

```
$ ssh brandon@localhost                                                                                                                                                                                                                           
No user exists for uid 1000                                                                                                                                                                                                                       
brandon@brandon-750-170se-DevContainer:~/workspace/docker-nix-intellij                                                                                                                                                                            
$ cat /etc/passwd | grep brandon                                                                                                                                                                                                                  
brandon:x:1000:1000:,,,:/home/brandon:/bin/bash                                                                                                                                                                                                   
brandon@brandon-750-170se-DevContainer:~/workspace/docker-nix-intellij                                                                                                                                                                            
$ whoami                                                                                                                                                                                                                                          
brandon                                                                   
```

### Steps to reproduce

I'm using the following docker container:
https://github.com/cornellcac/docker-nix-intellij

## Technical details

I'm running an Ubuntu 16.04 docker container with nix installed:

```
$ nix-shell -p nix-info --run "nix-info -m"                                                                                                                                                                                                       
warning: Nix search path entry ‘/nix/var/nix/profiles/per-user//nixenv/brandon/channels/’ does not exist, ignoring                                                                                                                                
warning: Nix search path entry ‘/nix/var/nix/profiles/per-user//nixenv/brandon/channels/’ does not exist, ignoring                                                                                                                                
 - system: `"x86_64-linux"`                                                                                                                                                                                                                       
 - host os: `Linux 4.10.0-40-generic, Ubuntu, 16.04.3 LTS (Xenial Xerus)`                                                                                                                                                                         
 - multi-user?: `no`                                                                                                                                                                                                                              
 - sandbox: `no`                                                                                                                                                                                                                                  
 - version: `nix-env (Nix) 1.11.14`                                                                                                                                                                                                               
 - channels(brandon): `"nixos-18.03pre120540.b8f7027360, nixpkgs-18.03pre120650.d6d96c3274"`                                                                                                                                                      
warning: Nix search path entry ‘/nix/var/nix/profiles/per-user//nixenv/brandon/channels/’ does not exist, ignoring                                                                                                                                
 - nixpkgs: `/home/brandon/.nix-defexpr/channels/nixpkgs`                                                                                                                                                                                         
                                                             
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32091
