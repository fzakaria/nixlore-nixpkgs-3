From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: MySQL 5.7 fails to build recently
Date: Tue, 27 Feb 2018 00:34:34 +0000
Message-ID: <35692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35692
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

MySQL 5.7 fails to build recently:

[mysql57_build_error.txt](https://github.com/NixOS/nixpkgs/files/1760767/mysql57_build_error.txt)
[default.nix](https://github.com/NixOS/nixpkgs/files/1760768/default.nix.txt)


 for me. This worked at one time, without issue.

### Steps to reproduce

You can use the attached default.nix with nix-shell, or perhaps just try installing the mysql57 package. One thing that really confuses me, by the way, is that if you comment out `mysql57` in default.nix, it still seems to try to build mysql. Seemingly it does this based on a reference in the shellHook, but this seems strange to me.


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`                                                                                                                                                                                                                                                    
 - host os: `Linux 4.13.0-32-generic, Ubuntu, 16.04.3 LTS (Xenial Xerus)`                                                                                                                                                                                                      
 - multi-user?: `no`                                                                                                                                                                                                                                                           
 - sandbox: `no`                                                                                                                                                                                                                                                               
 - version: `nix-env (Nix) 1.11.16`                                                                                                                                                                                                                                            
 - channels(brandon): `"nixpkgs-18.03pre129212.098c7f3d945, nixos-18.03pre129076.831ef4756e3"`                                                                                                                                                                                 
 - nixpkgs: `/nix/var/nix/profiles/per-user/brandon/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35692
