From: "drewmullen" <drewmullen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkShell needs more documentation in the manual
Date: Mon, 10 Aug 2020 17:39:42 +0000
Message-ID: <58624.c671492201@nixpkgs.nixlore.dev>
In-Reply-To: <58624@nixpkgs.nixlore.dev>
References: <58624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58624#issuecomment-671492201
X-GitHub-Login: drewmullen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When using `mkDerivation`, you need to set `name` and `src`. `mkShell` is a convenience utility that does not require that.

it appears as though `src` is no longer *required* with `mkDerivation` as ive been running `$ nix-shell shell.nix`. `name` is still required though.

shell.nix:
```
with import <nixpkgs> {};

stdenv.mkDerivation {
  name = "my-environment";

  buildInputs = with pkgs; [
     coreutils
     bash
     wget
     zip
     awscli
  ];
}
```
