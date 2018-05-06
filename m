From: "wilfreddenton" <wilfreddenton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpgme-1.11.1 - does not provide gpgme.h header file
Date: Sun, 06 May 2018 21:43:14 +0000
Message-ID: <40039.c386918126@nixpkgs.nixlore.dev>
In-Reply-To: <40039@nixpkgs.nixlore.dev>
References: <40039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40039#issuecomment-386918126
X-GitHub-Login: wilfreddenton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have actually gone down the `stack` + `nix` route. I created a `shell.nix` file:
```
{ghc}:

with let
  hostPkgs = import <nixpkgs> {};
  pinnedPkgs = hostPkgs.fetchFromGitHub {
    owner = "NixOS";
    repo = "nixpkgs";
    rev = "8ce802e8c8e99a0a7aed26e4f22725c56dd4cf80";
    sha256 = "15392s8gz6pn4ngh5lnl3xwifrja7vnvw732pm1bk3fil9aaf6g5";
  };
in import pinnedPkgs {};

haskell.lib.buildStackProject {
  inherit ghc;
  name = "env";
  buildInputs = [
    gpgme
    kubectl
    kubernetes-helm
    openssl
    postgresql
  ];
}
```
and added
```
nix:
  enable: true
  shell-file: shell.nix
```
to my `stack.yaml` file.

This resulted in the same error as above. This is why I've gone back now to just using `nix-env` to see if I could get it to work in this more simple setting and then try `nix-shell` later on.

Just now I tried your suggestion `nix-shell -p gpgme stack --run 'stack install bindings-gpgme'` and this also resulted in the same error.
