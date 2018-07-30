From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Distribute `nixos-rebuild` with non-nixos nix distribution
Date: Mon, 30 Jul 2018 13:37:23 +0000
Message-ID: <44135.c408865749@nixpkgs.nixlore.dev>
In-Reply-To: <44135@nixpkgs.nixlore.dev>
References: <44135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44135#issuecomment-408865749
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-shell version:
```command
$ nix-shell -E 'with import <nixpkgs> {}; stdenv.mkDerivation { name = "foo"; buildInputs = [ (nixos {}).nixos-rebuild ]; }'
```
or:
```command
$ nix-shell -E 'with import <nixpkgs> {}; stdenv.mkDerivation { name = "foo"; buildInputs = [ (nixos {}).nixos-rebuild ]; }' --command "nixos-rebuild dry-build"
```
