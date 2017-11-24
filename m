From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild needs access to current working directory
Date: Fri, 24 Nov 2017 17:38:01 +0000
Message-ID: <32007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32007
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
If the current working directory is deleted somehow, `nixos-rebuild switch` fails with the following message:
```
shell-init: error retrieving current directory: getcwd: cannot access parent directories: No such file or directory                                                                                                                                                                                                         
error: cannot get cwd: No such file or directory                                                                                                                                                                                                                                                                            
Use of uninitialized value $cwd in string eq at /nix/store/5myxkd61lv6bd6hchk6zln42qikzxqza-perl-5.24.3/lib/perl5/5.24.3/File/Temp.pm line 779.                                                                                                                                                                             
cannot fetch initial working directory: No such file or directory at /nix/store/5myxkd61lv6bd6hchk6zln42qikzxqza-perl-5.24.3/lib/perl5/5.24.3/File/Temp.pm line 784.                                                                                                                                                        
job-working-directory: error retrieving current directory: getcwd: cannot access parent directories: No such file or directory                                                                                                                                                                                              
building Nix...                                                                                                                                                                                                                                                                                                             
job-working-directory: error retrieving current directory: getcwd: cannot access parent directories: No such file or directory                                                                                                                                                                                              
job-working-directory: error retrieving current directory: getcwd: cannot access parent directories: No such file or directory                                                                                                                                                                                              
shell-init: error retrieving current directory: getcwd: cannot access parent directories: No such file or directory                                                                                                                                                                                                         
building the system configuration...                                                                                                                                                                                                                                                                                        
job-working-directory: error retrieving current directory: getcwd: cannot access parent directories: No such file or directory                                                                                                                                                                                              
error: cannot get cwd: No such file or directory                                                                                                                                                                                                                                                                            
Use of uninitialized value $cwd in string eq at /nix/store/5myxkd61lv6bd6hchk6zln42qikzxqza-perl-5.24.3/lib/perl5/5.24.3/File/Temp.pm line 779.                                                                                                                                                                             
cannot fetch initial working directory: No such file or directory at /nix/store/5myxkd61lv6bd6hchk6zln42qikzxqza-perl-5.24.3/lib/perl5/5.24.3/File/Temp.pm line 784.                                                                                                                                                        
job-working-directory: error retrieving current directory: getcwd: cannot access parent directories: No such file or directory                                                                                                                                                                                              
job-working-directory: error retrieving current directory: getcwd: cannot access parent directories: No such file or directory
```
I see no reason for `nixos-rebuild` to acces the cwd.
As it seems, this is not only the case for `nixos-rebuild` but also for `nix-shell` (where it makes sense to acces the cwd) etc.

### Steps to reproduce
```
mkdir ~/test
cd ~/test
rmdir ~/test
sudo nixos-rebuild switch
```

## Technical details
 - system: `"x86_64-linux"`                                                                                                                                                                                                                                                                                                 
 - host os: `Linux 4.9.52, NixOS, 18.03pre120540.b8f7027360 (Impala)`                                                                                                                                                                                                                                                       
 - multi-user?: `yes`                                                                                                                                                                                                                                                                                                       
 - sandbox: `no`                                                                                                                                                                                                                                                                                                            
 - version: `nix-env (Nix) 1.11.15`                                                                                                                                                                                                                                                                                         
 - channels(root): `"nixos-18.03pre120540.b8f7027360"`                                                                                                                                                                                                                                                                      
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32007
