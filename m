From: "jdagilliland" <jdagilliland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `stack setup` fails to compile a sanity check
Date: Sun, 08 Jan 2017 01:06:25 +0000
Message-ID: <21744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21744
X-GitHub-Login: jdagilliland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`stack setup` fails to install a sanity check even after deleting `~/.stack/`, however works in a nix-shell.
I'm not sure what I need to do in order to get ordinary `stack` commands to run in my regular nix environment.

### Steps to reproduce
```
-> % nix-env -q gcc-wrapper gmp stack | cat -
gcc-wrapper-5.4.0
gmp-6.1.1
stack-1.3.2
-> % rm -rf ~/.stack
-> % stack setup
Using latest snapshot resolver: lts-7.14
Writing implicit global project config file to: /home/jdag/.stack/global-project/stack.yaml
Note: You can change the snapshot via the resolver field there.
Downloaded lts-7.14 build plan.    
Fetched package index.                                                                                    
Populated index cache.    
Preparing to install GHC to an isolated location.
This will not interfere with any system-level installation.
Downloaded ghc-8.0.1.                                      
Installed GHC.                                                                
The GHC located at /home/jdag/.stack/programs/x86_64-linux/ghc-8.0.1/bin/ghc failed to compile a sanity check. Please see:

    http://docs.haskellstack.org/en/stable/install_and_upgrade/

for more information. Exception was:
Running /home/jdag/.stack/programs/x86_64-linux/ghc-8.0.1/bin/ghc /tmp/stack-sanity-check4023/Main.hs -no-user-package-db in directory /tmp/stack-sanity-check4023/ exited with ExitFailure 1

[1 of 1] Compiling Main             ( /tmp/stack-sanity-check4023/Main.hs, /tmp/stack-sanity-check4023/Main.o )
Linking /tmp/stack-sanity-check4023/Main ...

/nix/store/zgnh07lr5l9i3jnvl3b8ikkgfs23llnx-binutils-2.27/bin/ld: cannot find -lgmp
collect2: error: ld returned 1 exit status
`gcc' failed in phase `Linker'. (Exit code: 1)

```
_However_, when I re-run the command inside a `nix-shell`, I get a quite different result:
```
-> % nix-shell -p gcc -p gmp -p stack

[nix-shell:~]$ stack setup
stack will use a sandboxed GHC it installed
For more information on paths, see 'stack path' and 'stack exec env'
To use this GHC and packages outside of a project, consider using:
stack ghc, stack ghci, stack runghc, or stack exec

```
## Technical details

* System:
```
-> % lsb_release -a
No LSB modules are available.
Distributor ID: BunsenLabs
Description:    BunsenLabs GNU/Linux 8.6 (Hydrogen)
Release:        8.6
Codename:       bunsen-hydrogen
```
It's Debian Jessie basically

* Nix version:
```
-> % nix-env --version
nix-env (Nix) 1.11.5
```
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
```
-> % nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"17.03pre98398.7215118"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21744
