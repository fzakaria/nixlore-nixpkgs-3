From: "micxjo" <micxjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opam missing 'unzip' runtime dependency
Date: Wed, 06 Apr 2016 09:17:54 +0000
Message-ID: <14466.c206250356@nixpkgs.nixlore.dev>
In-Reply-To: <14466@nixpkgs.nixlore.dev>
References: <14466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14466#issuecomment-206250356
X-GitHub-Login: micxjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I'm new to nix and haven't looked too deeply at the ocaml support, but nixpkgs seems to only contain a small subset of the packages on OPAM, and a lot of what does exist looks out of date (for example, menhir is at `20140422` while OPAM has 11 releases listed since then). And then trying to install a popular package like core gives me an error on 16.03:

```
$ nix-env -iA nixos.ocamlPackages.core
error: assertion failed at /nix/store/j4l0lpl690vj9q6xa63hlcs6hnn56x7q-nixos-16.03.503.3f96280/nixos/pkgs/build-support/ocaml/default.nix:17:3
```

It seems like just getting the packages used in Real World Ocaml installed w/ nix would involve a lot of hacking and writing/updating nix expressions versus a single `opam install` command.
