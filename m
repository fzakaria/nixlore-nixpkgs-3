From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.dnssd build failure
Date: Wed, 06 Apr 2016 20:32:02 +0000
Message-ID: <14502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14502
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The Haskell package `dnssd` build fails due to missing `dns_sd` C library.

I assume it just needs a dependency on `avahi`. The [User's Guide to the Haskell Infrastructure](https://nixos.org/nixpkgs/manual/#users-guide-to-the-haskell-infrastructure) describes how to add non-Haskell dependencies to a Stack build, but what if I'm not using Stack?
### Steps to reproduce
```
nix-shell -p haskellPackages.dnssd
```
The build fails, outputting:
```
* Missing C library: dns_sd
This problem can usually be solved by installing the system package that
provides this library (you may need the "-dev" version). If the library is
already installed but in a non-standard location then you can use the flags
--extra-include-dirs= and --extra-lib-dirs= to specify where it is.
builder for ‘/nix/store/xsb0k05wx91arski8l4lzpa8j4rg7qg7-dnssd-0.1.0.0.drv’ failed with exit code 1
error: build of ‘/nix/store/xsb0k05wx91arski8l4lzpa8j4rg7qg7-dnssd-0.1.0.0.drv’ failed
/run/current-system/sw/bin/nix-shell: failed to build all dependencies
```
## Technical details
```
> nixos-version
16.09pre79434.e781a82 (Flounder)
> nix-env --version
nix-env (Nix) 1.11.2
> nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"16.09pre79434.e781a82"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14502
