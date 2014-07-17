From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] consul: new package
Date: Thu, 17 Jul 2014 10:26:51 +0000
Message-ID: <2955.c49289727@nixpkgs.nixlore.dev>
In-Reply-To: <2955@nixpkgs.nixlore.dev>
References: <2955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2955#issuecomment-49289727
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cstrahan: What do you think about adding a comment at the top of the go2nix generated file stating that it is generated/DO NOT EDIT (or something), and possibly the full command line used to generate it?

I made a small `default.nix` file for go2nix while trying to figure out how it's used (something to add to go2nix.git?):
```
# Usage: "nix-shell", then "./bin/go2nix"

{ pkgs ? import <nixpkgs> {} }:

with pkgs;

{
  go2nix = stdenv.mkDerivation {
    name = "go2nix-dev";
    buildInputs = [
      ruby
      rubyLibs.yajl_ruby
      rubyLibs.erubis
    ];
  };
}
```
Then I tried to re-generate deps.nix like this:
```
./bin/go2nix --pkg consul --out-nix deps.nix
```
But that didn't work. The goDeps list in deps.nix is empty. How do you run it?
