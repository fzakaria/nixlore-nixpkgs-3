From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Instructions for local haskell packages don't seem to work
Date: Mon, 08 Apr 2019 19:13:30 +0000
Message-ID: <55969.c480967898@nixpkgs.nixlore.dev>
In-Reply-To: <55969@nixpkgs.nixlore.dev>
References: <55969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55969#issuecomment-480967898
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Revisiting this, I think it might be something to do with how the command is told about nixpkgs. The docs don't mention `nix build` at all, only `nix-build` and `nix-shell`. I think `nix build` is getting nixpkgs from the environment variable, NIX_PATH.

These work:
```
nix-build "<nixpkgs>" -A haskellPackages.hsqml-demo-morris
nix-shell "<nixpkgs>" -A haskellPackages.hsqml-demo-morris.env
```
Bizarrely, after running those successfully, `nix build nixpkgs.haskellPackages.hsqml-demo-morris` starts working as well. I have no idea what's going on anymore.
