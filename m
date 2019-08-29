From: "cgensoul" <cgensoul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package with attribute path nixpkgs.mysql-client.dev is incoherent on darwin
Date: Thu, 29 Aug 2019 05:39:26 +0000
Message-ID: <67144.c526031723@nixpkgs.nixlore.dev>
In-Reply-To: <67144@nixpkgs.nixlore.dev>
References: <67144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67144#issuecomment-526031723
X-GitHub-Login: cgensoul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was trying to install mysql library (and includes) to be able to install OCaml bindings to this library. My intent was to rely on nix just for the native MySQL library and to use opam (the OCaml package manager) to install the OCaml bindings. But the `opam install mysql` command fails due to this problem.

I used a simple shell.nix containing the following code :
```
{ pkgs ? import <nixpkgs> {} }:

with pkgs;

mkShell {
  inputsFrom = [ mysql-client.dev ];
  buildInputs = [ mysql-client.dev ];
}
```
which drops me into a shell where `opam install mysql` properly finds `mysql_config` whose `--libs`  option correctly points to the right directory for MySQL headers (-L cc option) but produces `-lmariadb` as library flag (-l cc option) instead of one of the lib names actually present in the library directory.
