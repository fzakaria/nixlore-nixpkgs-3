From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bundler installs gems using the wrong ruby
Date: Fri, 27 Jan 2017 09:45:51 +0000
Message-ID: <22127.c275626487@nixpkgs.nixlore.dev>
In-Reply-To: <22127@nixpkgs.nixlore.dev>
References: <22127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22127#issuecomment-275626487
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was looking for the pure nix way of doing - overriding the ruby dependency for bundler does indeed do the trick:
```nix
{ pkgs ? import <nixpkgs> {} }:

let
  ruby = pkgs.ruby_2_4;
  bundler = pkgs.bundler.override { inherit ruby; };

in pkgs.stdenv.mkDerivation rec {
  name = "org";

  buildInputs = [
    bundler
    ruby
  ] ++ (with pkgs; [
    gcc
    libffi
    nwdiag
  ]);
}
```
Thanks @zimbatm !
