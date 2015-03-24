From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 2.7 Full: sqlite3 module doesn't work in virtualenv
Date: Tue, 24 Mar 2015 01:40:50 +0000
Message-ID: <492.c85285106@nixpkgs.nixlore.dev>
In-Reply-To: <492@nixpkgs.nixlore.dev>
References: <492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/492#issuecomment-85285106
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting this with just nix-shell and straight nix python (with no virtualenv). Should I open a separate ticket?
``` nix
let
  pkgs = import <nixpkgs> {};
in
{ stdenv ? pkgs.stdenv }:

with pkgs; stdenv.mkDerivation {
  name = "python-nix";
  version = "0.1.0.0";
  src = ./.;
  buildInputs = [ python nixops sqlite ];
}
```
results in an environment that can't `import sqlite3` properly.
