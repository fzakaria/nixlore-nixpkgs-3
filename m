From: "mhwombat" <mhwombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Agda can't find standard library modules
Date: Sun, 02 Jun 2019 23:35:04 +0000
Message-ID: <62546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62546
X-GitHub-Login: mhwombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Agda can't find standard library modules.

### Steps to reproduce

1. Install `haskellPackages.Agda` and `AgdaStdlib`.

2. Create the following file called `hello-world.agda`.

```
module hello-world where

open import IO

main = run (putStrLn "Hello, World!")
```

3. At a shell prompt, type `agda --compile hello-world.agda`.

```
$ agda --compile hello-world.agda
Checking hello-world (/home/amy/néal/agda/hello-world.agda).
/home/amy/néal/agda/hello-world.agda:3,1-15
Failed to find source of module IO in any of the following
locations:
  /home/amy/néal/agda/IO.agda
  /home/amy/néal/agda/IO.lagda
  /nix/store/yrcgczibkkx3zgry8g44l9gamz0k87fh-Agda-2.6.0.1-data/share/ghc-8.6.5/x86_64-linux-ghc-8.6.5/Agda-2.6.0.1/lib/prim/IO.agda
  /nix/store/yrcgczibkkx3zgry8g44l9gamz0k87fh-Agda-2.6.0.1-data/share/ghc-8.6.5/x86_64-linux-ghc-8.6.5/Agda-2.6.0.1/lib/prim/IO.lagda
when scope checking the declaration
  open import IO

```
## Technical details

```
$ nix-shell -p nix-info --run "nix-info -m"
warning: unknown setting 'system-features'
these paths will be fetched (0.11 MiB download, 0.45 MiB unpacked):
  /nix/store/61shjilahl0d237fg9b3z3chza2lgms4-patchelf-0.9
  /nix/store/67ddmyshs02nqkfs2sgyvq3wn0fgdpwa-bash-interactive-4.4-p23-dev
  /nix/store/bh0034wm3y1zrizdg3pcfx6h56lc7wk3-stdenv-linux
copying path '/nix/store/67ddmyshs02nqkfs2sgyvq3wn0fgdpwa-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/61shjilahl0d237fg9b3z3chza2lgms4-patchelf-0.9' from 'https://cache.nixos.org'...
copying path '/nix/store/bh0034wm3y1zrizdg3pcfx6h56lc7wk3-stdenv-linux' from 'https://cache.nixos.org'...
warning: unknown setting 'system-features'
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.118, NixOS, 19.09pre181392.4ab1c14714f (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
warning: unknown setting 'system-features'
 - version: `nix-env (Nix) 2.1.3`
warning: unknown setting 'system-features'
 - channels(amy): `"nixpkgs-18.09.1676.7e88992a8c7"`
warning: unknown setting 'system-features'                                                                                   
 - channels(root): `"nixos-19.09pre181392.4ab1c14714f"`                                                                      
warning: unknown setting 'system-features'                                                                                   
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`                                                             

```                                                                                                                             

Note: Possibly related to issue #19434.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62546
