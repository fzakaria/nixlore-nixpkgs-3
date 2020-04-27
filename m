From: "cw789" <cw789@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elixir's setupHook causes compiler to emit warnings for all code
Date: Mon, 27 Apr 2020 09:36:09 +0000
Message-ID: <85265.c619859847@nixpkgs.nixlore.dev>
In-Reply-To: <85265@nixpkgs.nixlore.dev>
References: <85265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85265#issuecomment-619859847
X-GitHub-Login: cw789
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue was already mentioned here:

- [discourse.nixos.org: Elixir: compilation warnings only in nix-shell – ERL_LIBS](https://discourse.nixos.org/t/elixir-compilation-warnings-only-in-nix-shell-erl-libs/3917)
- [elixirforum.com: Compilation warnings (clause cannot match) in mix-and-otp tutorial](https://elixirforum.com/t/compilation-warnings-clause-cannot-match-in-mix-and-otp-tutorial/25114)
- [discourse.nixos.org: State of the BEAM Ecosystem in Nix](https://discourse.nixos.org/t/state-of-the-beam-ecosystem-in-nix/4202)

I personally for now set the needed ERL_LIBS manually for my environments:
```
with import <nixpkgs> {};
let
  elixir = pkgs.buildPackages.beam.packages.erlangR22.elixir_1_10;
  hex = pkgs.buildPackages.beam.packages.erlangR22.hex;
in
pkgs.mkShell {
  LANG = "C.UTF8";
  CLEANED_ERL_LIBS = "${hex}/lib/erlang/lib";
  buildInputs = [elixir hex];
  shellHook = ''
    export ERL_LIBS=$CLEANED_ERL_LIBS
  '';
}
```
So I'm not sure if setting ERL_LIBS is still really needed for Elixir.

@DianaOlympos
Did you find out something new about this topic?
