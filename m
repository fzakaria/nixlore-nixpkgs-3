From: "dywedir" <dywedir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bat can't be installed
Date: Fri, 02 Nov 2018 20:31:57 +0000
Message-ID: <49642.c435500187@nixpkgs.nixlore.dev>
In-Reply-To: <49642@nixpkgs.nixlore.dev>
References: <49642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49642#issuecomment-435500187
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-shell`
```nix
{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  buildInputs = with pkgs; [
    cmake pkgconfig zlib
    rustc cargo
    darwin.apple_sdk.frameworks.Security libiconv
  ];
}
```
— same result (with `cargo build` first)

UPD. Same error with `nur.repos.mozilla.latest.rustChannels.stable.rust`
So, this is probably not related to nixpkgs
