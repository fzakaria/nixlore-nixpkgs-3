From: "katyo" <katyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haxe + OpenFl Could not initialize SDL: No available video device.
Date: Sun, 15 Dec 2019 12:38:32 +0000
Message-ID: <40964.c565805919@nixpkgs.nixlore.dev>
In-Reply-To: <40964@nixpkgs.nixlore.dev>
References: <40964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40964#issuecomment-565805919
X-GitHub-Login: katyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works for me with _`default.nix`_ below:
```nix
{ pkgs ? import <nixpkgs> {} }:
with pkgs;
stdenv.mkDerivation {
  name = "haxeapp";

  # export paths to be able to run tests
  LD_LIBRARY_PATH = with xorg; "${libX11}/lib:${libXext}/lib:${libXinerama}/lib:${libXi}/lib:${libXrandr}/lib:${libglvnd}/lib";

  buildInputs = [ stdenv pkgconfig libglvnd ] ++
    (with xorg; [ libX11 libXext libXinerama libXi libXrandr ]);
}
```
As an option you can simply run `nix-shell` to test it:
```sh
$ nix-shell
$ haxelib run openfl test linux
```
 Of course, you should use `wrapProgram` for executables to create final nix derivations (packages).
