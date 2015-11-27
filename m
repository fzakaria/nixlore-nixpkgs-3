From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: nix-shell with buildEnv is broken
Date: Fri, 27 Nov 2015 10:27:45 +0000
Message-ID: <11303.c160107406@nixpkgs.nixlore.dev>
In-Reply-To: <11303@nixpkgs.nixlore.dev>
References: <11303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11303#issuecomment-160107406
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, I really do have an issue here. When I try again it just does not work.
```
freddy@fr-laptop:/tmp$ cat shell.nix 
with import <nixpkgs> {};

( pkgs.python35.buildEnv.override  {
  extraLibs = with pkgs.python35Packages; [ numpy toolz ];
}).env
```
```
freddy@fr-laptop:/tmp$ nix-shell -I nixpkgs=~/Code/nixpkgs --option extra-binary-caches https://hydra.nixos.org --pure --run "python3 -c 'import toolz'"
Traceback (most recent call last):
  File "<string>", line 1, in <module>
ImportError: No module named 'toolz'
```
```
freddy@fr-laptop:~/Code/nixpkgs$ git log -1
commit ade9f7167dd1fec622c1f0ff7725cb6f6743b45d
Author: Peter Simons <simons@cryp.to>
Date:   Fri Nov 27 11:16:29 2015 +0100

    nix-prefetch-git: make sure the script is interpreted by bash

    Fixes https://github.com/NixOS/nixpkgs/issues/11284.
```
