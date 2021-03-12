From: "plredmond" <plredmond@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "haskellPackages.extend" and "haskellPackages.override" are incompatible
Date: Fri, 12 Mar 2021 15:58:01 +0000
Message-ID: <26561.c797582063@nixpkgs.nixlore.dev>
In-Reply-To: <26561@nixpkgs.nixlore.dev>
References: <26561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26561#issuecomment-797582063
X-GitHub-Login: plredmond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`all-cabal-hashes` is a top level attribute which afaik doesn't require `haskellPackages.override` to override; a normal overlay works i think
```sh-session
$ echo '(import <nixpkgs> {}).all-cabal-hashes' | nix repl
Welcome to Nix version 2.3.10. Type :? for help.

«derivation /nix/store/dsmwfbmcwj2yl34p98mqbrp9kcnxr4k4-214ceb3bed92d49a0dffc6c2d8d21b1d0bcc7c25.tar.gz.drv»

$ echo '(import <nixpkgs> { overlays = [ (self: super: { all-cabal-hashes = "foo"; }) ]; }).all-cabal-hashes' | nix repl
Welcome to Nix version 2.3.10. Type :? for help.

"foo"
```
https://github.com/NixOS/nixpkgs/issues/26561#issuecomment-308800775

>  `override` allows you to change the arguments that `callPackage` provides to the package, while `extend` allows you to coherently change fields of the resulting package.

Though, perhaps what I have suggested above does not accomplish the desired effect?
