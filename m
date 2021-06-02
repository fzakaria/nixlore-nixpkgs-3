From: "anka-213" <anka-213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build useful docker images on OS X (darwin)
Date: Wed, 02 Jun 2021 02:24:39 +0000
Message-ID: <16696.c852662796@nixpkgs.nixlore.dev>
In-Reply-To: <16696@nixpkgs.nixlore.dev>
References: <16696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16696#issuecomment-852662796
X-GitHub-Login: anka-213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[This answer](https://discourse.nixos.org/t/building-a-docker-image-on-macos-with-remote-builder/7541/2?u=anka-213) helped for me. Instead of using `--system x86_64-linux`, you can use `--argstr system x86_64-linux` with a nix expression like this
```
{ system ? "x86_64-linux", pkgs ? import <nixpkgs> { inherit system; } }:
...
```
For example
```
nix-build -j 1 --argstr system x86_64-linux -E '{ system ? "x86_64-linux", pkgs ? import <nixpkgs> { inherit system; } }: pkgs.dockerTools.buildImage { name = "nix-htop"; contents = pkgs.htop; config = { Cmd = [ "/bin/htop" ]; }; }'
```
