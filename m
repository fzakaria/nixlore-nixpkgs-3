From: "mhwombat" <mhwombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Please backport ghc-8.8.3 into release-19.03
Date: Sun, 12 Apr 2020 20:23:23 +0000
Message-ID: <85100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85100
X-GitHub-Login: mhwombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I installed `ghc` and `stack` using NixOS 19.09. When I try to use `stack`, it looks for GHC 8.8.3. However, the version of ghc installed is 8.6.5.

**To Reproduce**
Steps to reproduce the behavior:
1. Use NixOS v19.09.
2. Include `ghc` and `stack` in packages list.
3. `nixos-rebuild switch --upgrade`
4. `stack new helloworld new-template`

**Expected behavior**
A new project called "helloworld" should be created.

**Screenshots**
```
$ stack new helloworld new-template
error: attribute 'ghc883' missing, at (string):1:43
(use '--show-trace' to show detailed location information)
```

**Additional context**
Possibly related to #21470?

**Metadata**

```
$ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/5h35s50503spks8gkxdv3kk4szz8vx9g-bash-interactive-4.4-p23-dev                                                   
copying path '/nix/store/5h35s50503spks8gkxdv3kk4szz8vx9g-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...    
 - system: `"x86_64-linux"`                                                                                                  
 - host os: `Linux 4.19.114, NixOS, 19.09.2395.02f2241354a (Loris)`                                                          
 - multi-user?: `yes`                                                                                                        
 - sandbox: `yes`                                                                                                            
 - version: `nix-env (Nix) 2.3.3`                                                                                            
 - channels(amy): `"nixpkgs-18.09.1676.7e88992a8c7"`                                                                         
 - channels(root): `"nixos-19.09.2395.02f2241354a"`                                                                          
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`                                                             

```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85100
