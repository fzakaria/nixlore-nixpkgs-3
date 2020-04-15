From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Getting Python Extensions to GDB
Date: Wed, 15 Apr 2020 19:05:26 +0000
Message-ID: <48809.c614224176@nixpkgs.nixlore.dev>
In-Reply-To: <48809@nixpkgs.nixlore.dev>
References: <48809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48809#issuecomment-614224176
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's an expression
```nix
{ pkgs ? import <nixpkgs> {}
, _gdb ? pkgs.gdb
, python3 ? pkgs.python3
, enableDebugging ? pkgs.enableDebugging
, makeWrapper ? pkgs.makeWrapper
, runCommand ? pkgs.runCommand
}: rec {
  unpackSrc = drv: runCommand "${drv.name}-unpacked" { inherit (drv) src; } ''
    unpackPhase
    mv "$sourceRoot" "$out"
    '';

  debugpy = let
      self = enableDebugging (
        #output '/nix/store/fip9hficzysnpa4g3nkykp0p06bfm33v-python3-3.7.6' is not allowed to refer to the following paths:
        #  /nix/store/bs24q7v5hzg92zq5l56r7yhnp5ljzjv0-openssl-1.1.1d-dev
        python3.overrideAttrs (old: { disallowedReferences = []; }) #TODO bit of a hack? debug symbols or something probably ends up referring to openssl
        );
    in
      python3.override { inherit self; };

  gdb = runCommand "gdb-withpy" { buildInputs = [ makeWrapper ]; } ''
    mkdir -p "$out/bin"
    makeWrapper "${_gdb}/bin/gdb" "$out/bin/gdb" \
      --add-flags '-ex "source ${unpackSrc debugpy}/Tools/gdb/libpython.py"'
    '';

  }


```
