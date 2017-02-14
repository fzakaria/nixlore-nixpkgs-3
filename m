From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Replacing modules
Date: Tue, 14 Feb 2017 15:55:59 +0000
Message-ID: <22764.c279747755@nixpkgs.nixlore.dev>
In-Reply-To: <22764@nixpkgs.nixlore.dev>
References: <22764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22764#issuecomment-279747755
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using a fully qualified path to denote modules is unsound because there is no guarantee that `<nixpkgs>` points at the Nixpkgs tree used in the current evaluation. For example, if I do
```
nix-build /my/nixpkgs/nixos/tests/foo.nix -A test
```
then `<nixpkgs>` does not point at `/my/nixpkgs`. Similarly, in a multi-machine NixOps network spec, each machine could use a different Nixpkgs tree. (I don't think NixOps actually already supports that, but you get the idea.)

It might be better to have something that uses module filenames relative to the current Nixpkgs tree, e.g.
```
disableModules = [ "nixos/modules/services/databases/postgresql.nix" ];
```
(I wouldn't call it `replaces` because it doesn't actually replace a module.) The path of the current machine's Nixpkgs tree is available via `config.nixpkgs.path` IIRC.
