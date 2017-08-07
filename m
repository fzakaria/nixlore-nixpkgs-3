From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-Compilation: State of the union for x86_64-linux binaries on darwin
Date: Mon, 07 Aug 2017 20:17:01 +0000
Message-ID: <27934.c320768835@nixpkgs.nixlore.dev>
In-Reply-To: <27934@nixpkgs.nixlore.dev>
References: <27934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27934#issuecomment-320768835
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lo1tuma oh, I see. So in that case just doing the following:
```nix
{ pkgs ? import <nixpkgs> {} }:

let
  inherit (pkgs) dockerTools;
  linuxPkgs = import <nixpkgs> { system = "x86_64-linux"; };
in
  dockerTools.buildImage {
    name = "hello";
    tag = "latest";
    config = {
      Cmd = [ "${linuxPkgs.hello}/bin/hello" ];
    };
  }
```
Should be fine if binaries are available in the cache. And with @puffnfresh's builder, it should build them seamlessly in the background Linux VM similarly to how Docker for Mac works. Cross compilation would also be nice but feels like a much gnarlier problem.

Unfortunately, the above snippet does not work on my Nix on macOS because it claims that Docker is unsupported on Darwin. Did you do something special to make our `docker` package work on macOS there?
