From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] misc pkgs: Darwin -> Linux cross compilation
Date: Fri, 14 Sep 2018 12:45:12 +0000
Message-ID: <46534.c421347163@nixpkgs.nixlore.dev>
In-Reply-To: <46534@nixpkgs.nixlore.dev>
References: <46534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46534#issuecomment-421347163
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am currently running in the following error, when i build a docker image with just `hello`:
```
» docker run --rm nixos-cross-hello:latest
Inconsistency detected by ld.so: get-dynamic-info.h: 147: elf_get_dynamic_info: Assertion `info[DT_RUNPATH] == NULL' failed!
```
with this derivation:
```nix
let
  pkgs = import ../nixpkgs {};
  crossSystem = rec {
    config = "x86_64-linux-gnu";
    arch = "x86_64";
    platform = (with pkgs.lib.systems.platforms; pc64 // { kernelMajor = "2.6"; });
  };
  crossPkgs = import ../nixpkgs {
    inherit crossSystem;
  };
in
pkgs.dockerTools.buildImage{
 name = "nixos-cross-hello";
 tag  = "latest";
 contents = crossPkgs.hello;
 config = {
 Cmd = [ "./bin/hello" ];
 };
}
```
