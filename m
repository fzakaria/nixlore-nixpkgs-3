From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity-tools: fix buildImage
Date: Mon, 03 Feb 2020 20:03:42 +0000
Message-ID: <78945.c581592887@nixpkgs.nixlore.dev>
In-Reply-To: <78945@nixpkgs.nixlore.dev>
References: <78945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78945#issuecomment-581592887
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace:

default.nix:
```nix
{pkgs ? import <nixpkgs> {} }:

with pkgs;

singularity-tools.buildImage {
  name = "test";
  diskSize = 1024*25;
  contents = [ hello openjdk8 ];
  runScript = "${hello}/bin/hello";
}
```
edit: fixed bad copy-paste
