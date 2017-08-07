From: "lo1tuma" <lo1tuma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-Compilation: State of the union for x86_64-linux binaries on darwin
Date: Mon, 07 Aug 2017 15:41:54 +0000
Message-ID: <27934.c320699751@nixpkgs.nixlore.dev>
In-Reply-To: <27934@nixpkgs.nixlore.dev>
References: <27934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27934#issuecomment-320699751
X-GitHub-Login: lo1tuma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following example builds successfully on macOS:
```
{ pkgs ? import <nixpkgs> {} }:

let
  inherit (pkgs) dockerTools;
in
  dockerTools.buildImage {
    name = "hello";
    tag = "latest";
    config = {
      Cmd = [ "${pkgs.hello}/bin/hello" ];
    };
  }
```
I can even load the image via `docker load < ./result`, but I can’t run it because the `hello` binary in the image is a macOS binary.
