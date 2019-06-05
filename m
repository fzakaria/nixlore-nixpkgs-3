From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkShell needs more documentation in the manual
Date: Wed, 05 Jun 2019 09:17:18 +0000
Message-ID: <58624.c499005757@nixpkgs.nixlore.dev>
In-Reply-To: <58624@nixpkgs.nixlore.dev>
References: <58624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58624#issuecomment-499005757
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using `mkDerivation`, you need to set `name` and `src`. `mkShell` is a convenience utility that does not require that.

In fact it is just `mkDerivation` wrapper:

https://github.com/NixOS/nixpkgs/blob/d0017d7b7e0d36ec7c905ab75b59494eb36fb2d0/pkgs/build-support/mkshell/default.nix#L31

that

1. sets a default name:
    https://github.com/NixOS/nixpkgs/blob/d0017d7b7e0d36ec7c905ab75b59494eb36fb2d0/pkgs/build-support/mkshell/default.nix#L32
2. removes phases in order to not need `src`:
    https://github.com/NixOS/nixpkgs/blob/d0017d7b7e0d36ec7c905ab75b59494eb36fb2d0/pkgs/build-support/mkshell/default.nix#L33
3. Sets up dummy phase to prevent `nix build`:
    https://github.com/NixOS/nixpkgs/blob/d0017d7b7e0d36ec7c905ab75b59494eb36fb2d0/pkgs/build-support/mkshell/default.nix#L40-L45
4. Also, there is `inputsFrom`, that allows you to inherit inputs from other packages:
    https://github.com/NixOS/nixpkgs/blob/d0017d7b7e0d36ec7c905ab75b59494eb36fb2d0/pkgs/build-support/mkshell/default.nix#L14-L20

The last part is little harder to understand and perhaps it would deserve a comment but otherwise the code is quite legible and linking there from manual should be enough.
