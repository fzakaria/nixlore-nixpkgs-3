From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `intero` is broken: `stack` cannot run `intero`
Date: Thu, 29 Dec 2016 11:57:11 +0000
Message-ID: <21495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21495
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The `emacs` / `intero` integration is broken.

### Steps to reproduce
```
deepfire@andromedae:~/src/tmp$ cat > shell.nix
{ nixpkgs ? import <nixpkgs> {}, pkgs ? nixpkgs.pkgs }:
(pkgs.haskellPackages.callPackage
  ({ mkDerivation
   , emacs
   , intero
   , stack
   , nix
   }:
   mkDerivation {
     pname = "foo";
     version = "0.0.1";
     src = ./.;
     isLibrary = false;
     isExecutable = true;
     executableHaskellDepends = [
          ((pkgs.emacsPackagesNgGen pkgs.emacs).emacsWithPackages
	   (epkgs: [ epkgs.melpaPackages.intero ]))
	  intero
   	  stack
   	  nix
     ];
     description = "Foo";
     license = "foo";
   })
  {}).env

deepfire@andromedae:~/src/tmp$ nix-shell --pure
[nix-shell:~/src/tmp]$ emacs --no-init --batch --eval '(load-library "intero")' --eval '(message "intero: %s" (intero-installed-p))'
Loading /nix/store/yl5mbp2k0gh8fh2l4z9xix4i6kfr9r7p-emacs-25.1/share/emacs/site-lisp/site-start.el (source)...
Loading intero...
intero: not-installed

[nix-shell:~/src/tmp]$ stack exec intero
error: Nix database directory ‘/nix/var/nix/db’ is not writable: Permission denied

[nix-shell:~/src/tmp]$ stack --nix exec intero
error: Nix database directory ‘/nix/var/nix/db’ is not writable: Permission denied
```
## Technical details

* System: 17.03.git.09af945 (Gorilla) (unrelated changes atop `de99dc50495e0fb75a039586b882d1cd1b51eb0b`)
* Nix version: nix-env (Nix) 1.11.4
* Nixpkgs version: "17.03.git.09af945e3fM" (unrelated changes atop `de99dc50495e0fb75a039586b882d1cd1b51eb0b`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21495
