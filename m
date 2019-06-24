From: "gamb" <gamb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.postgrest broken
Date: Mon, 24 Jun 2019 13:25:56 +0000
Message-ID: <37442.c505008733@nixpkgs.nixlore.dev>
In-Reply-To: <37442@nixpkgs.nixlore.dev>
References: <37442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37442#issuecomment-505008733
X-GitHub-Login: gamb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Further to this setting up a shell with postgrest looks like:
```nixos
{ pkgs ? import <nixpkgs> {} }:
let
  postgrest = (import (fetchTarball {
    url = "https://github.com/nixos/nixpkgs/archive/aea148274b531f0a0cfe66dabb74bb2f22d3d83d.tar.gz";
    sha256 = "1mfab58i8v9xbnshb0y3hi37m45g8pxm0465vm7dq0fykf71w6mc";
  }) {}).haskellPackages.postgrest;
in
pkgs.mkShell {
  buildInputs = [ postgrest ];
  shellHook = ''
    export PATH="${postgrest}/bin:$PATH"
  '';
}
```
Then just `nix-shell` in and the `postgrest` command should be available (in `PATH`)
