From: "zeratax" <zeratax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MangoHud
Date: Sat, 04 Jul 2020 03:37:43 +0000
Message-ID: <84686.c653715899@nixpkgs.nixlore.dev>
In-Reply-To: <84686@nixpkgs.nixlore.dev>
References: <84686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84686#issuecomment-653715899
X-GitHub-Login: zeratax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried myself at this and have a working package now for NUR https://github.com/ZerataX/nur-packages/blob/master/pkgs/MangoHud/default.nix based on https://github.com/nix-community/nur-combined/blob/master/repos/dandellion/pkgs/MangoHUD/default.nix

But I haven't yet figured out how to create a 32 and 64-bit version. Depending on the game both are necessary.

To just get a 32bit version I currently just use:
```nix
{ pkgs ? import <nixpkgs> {} }:

{
  # The `lib`, `modules`, and `overlay` names are special
  lib = import ./lib { inherit pkgs; }; # functions
  modules = import ./modules; # NixOS modules
  overlays = import ./overlays; # nixpkgs overlays

  mangohud = pkgs.pkgsi686Linux.callPackage ./pkgs/MangoHud { };
}
```
instead of just `mangohud = pkgs.callPackage ./pkgs/MangoHud { };`
