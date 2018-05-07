From: "wilfreddenton" <wilfreddenton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpgme-1.11.1 - does not provide gpgme.h header file
Date: Mon, 07 May 2018 13:01:06 +0000
Message-ID: <40039.c387056952@nixpkgs.nixlore.dev>
In-Reply-To: <40039@nixpkgs.nixlore.dev>
References: <40039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40039#issuecomment-387056952
X-GitHub-Login: wilfreddenton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to get the`stack + nix` integration to work with the following:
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
    autoconf
    automake
    gpgme
    kubectl
    kubernetes-helm
    libtool
    openssl
    postgresql
  ];
  STACK_IN_NIX_EXTRA_ARGS = " --extra-lib-dirs=${gpgme}/lib";
}
```
Turns out what I needed was `STACK_IN_NIX_EXTRA_ARGS = " --extra-lib-dirs=${gpgme}/lib";` which is explained in the `stack` documentation [here](https://docs.haskellstack.org/en/v1.0.2/nix_integration/#using-a-custom-shellnix-file).

I still wish there was a way to get this to work without having to rely on a `stack` feature.
