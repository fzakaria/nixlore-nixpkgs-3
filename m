From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim plugin "LanguageClient-neovim" seems to miss dependencies
Date: Mon, 12 Mar 2018 12:40:12 +0000
Message-ID: <33391.c372295948@nixpkgs.nixlore.dev>
In-Reply-To: <33391@nixpkgs.nixlore.dev>
References: <33391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33391#issuecomment-372295948
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@garbas I'd love to. Unfortunately, because I bake vim directly into `configuration.nix`, I would need to rebuild _a lot_: `these paths will be fetched (1077.08 MiB download, 3725.46 MiB unpacked):`.

Is there a way to build only one package from `configuration.nix`?

Am trying with
```
{ pkgs ? (import <nixpkgs> {}) }:

let
  vim = import ./pkgs/vim.nix { pkgs = pkgs; lib = pkgs.lib; };
in

pkgs.stdenv.mkDerivation rec {
    name = "vim";
    src = /var/empty;
    version = "0.0.0";

    buildInputs = vim;

}
```
and `nix-build script.nix -I nixpkgs=/my/checkout`.
