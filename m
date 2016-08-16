From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: use buildEnv for application, remove PYTHONPATH wrapper
Date: Tue, 16 Aug 2016 14:16:35 +0000
Message-ID: <16672.c240115298@nixpkgs.nixlore.dev>
In-Reply-To: <16672@nixpkgs.nixlore.dev>
References: <16672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16672#issuecomment-240115298
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't figure out a way to give outputs to `pkgs.buildEnv`. Since it uses its own builder I don't think it has been implemented. Is that correct @vcunat ?

Example:
```
$ nix-shell -E 'with import <nixpkgs>{}; (pkgs.python35.buildEnv.override { extraLibs=[python35Packages.pytest]; outputs=["bin"];}).env'  -I nixpkgs=.
error: anonymous function at /home/freddy/Data/Data/Code/libraries/nixpkgs/pkgs/build-support/buildenv/default.nix:7:1 called with unexpected argument ‘outputs’, at /home/freddy/Data/Data/Code/libraries/nixpkgs/pkgs/development/interpreters/python/wrapper.nix:12:6
(use ‘--show-trace’ to show detailed location information)
```
