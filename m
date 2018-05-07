From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpgme-1.11.1 - does not provide gpgme.h header file
Date: Mon, 07 May 2018 19:37:25 +0000
Message-ID: <40039.c387178559@nixpkgs.nixlore.dev>
In-Reply-To: <40039@nixpkgs.nixlore.dev>
References: <40039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40039#issuecomment-387178559
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok- I might have found the problem. Try this shell.nix,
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
    gpgme libgpgerror
    kubectl
    kubernetes-helm
    libtool
    openssl
    postgresql
  ];
}
```
You need libgpgerror for the gpgme header to work properly.

**Update:**

It looks like we are not properly propagating inputs to generic-stack-builder.nix. ```libgpgerror``` is not being pulled into ```$STACK_IN_NIX_EXTRA_ARGS``` despite being necessary for gpgme.h to work (and a propagated input).

/cc @peti @ElvishJerricco @Ericson2314
