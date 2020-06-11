From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LLD linker does not have required nixpkgs wrapper script and flags
Date: Thu, 11 Jun 2020 15:38:13 +0000
Message-ID: <24744.c642744732@nixpkgs.nixlore.dev>
In-Reply-To: <24744@nixpkgs.nixlore.dev>
References: <24744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24744#issuecomment-642744732
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I discovered that the following can be used for incremental development:
```nix
{ pkgs ? import <nixpkgs> {} }:
let
  bintools_lld = pkgs.wrapBintoolsWith {
    bintools = pkgs.llvmPackages_10.bintools;
  };
in pkgs.mkShell {
  buildInputs = [ pkgs.stdenv bintools_lld ];
  hardeningDisable = [ "fortify" ];
  NIX_CFLAGS_LINK = "-fuse-ld=lld";
}
```
It would be great if there was an easier way to achieve that, but I'm unsure of what would be a good way to expose lld.
