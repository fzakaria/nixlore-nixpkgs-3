From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `stack exec` complains about missing GHC
Date: Wed, 28 Dec 2016 17:07:09 +0000
Message-ID: <21470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21470
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`stack exec` complains about missing GHC.

### Steps to reproduce
```
deepfire@andromedae:~$ nix-env --query --installed | grep 'ghc\|stack'
ghc-8.0.1
stack-1.3.0
deepfire@andromedae:~$ stack exec ghc
No compiler found, expected minor version match with ghc-8.0.1 (x86_64) (based on resolver setting in /home/deepfire/.stack/global-project/stack.yaml).
To install the correct GHC into /home/deepfire/.stack/programs/x86_64-linux/, try running "stack setup" or use the "--install-ghc" flag. To use your system GHC installation, run "stack config set system-ghc --global true", or use the "--system-ghc" flag.
```


## Technical details
* System: 17.03.git.de99dc5 (Gorilla)
* Nix version: nix-env (Nix) 1.11.4
* Nixpkgs version: "17.03.git.de99dc5049"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21470
