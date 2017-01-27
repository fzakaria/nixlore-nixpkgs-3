From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bundler installs gems using the wrong ruby
Date: Fri, 27 Jan 2017 08:53:55 +0000
Message-ID: <22127.c275617112@nixpkgs.nixlore.dev>
In-Reply-To: <22127@nixpkgs.nixlore.dev>
References: <22127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22127#issuecomment-275617112
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How do you select the version of ruby that's available?

The issue is a limitation of bundler. It has to be installed with the same version of ruby that you are using. If you are using rvm or other ruby version switcher then install bundler with that tool. For a pure nix solution use something like this:
```nix
{}:
let
  pkgs = import <nixpkgs> {};
  stdenv = pkgs.stdenv;
  ruby = ruby_2_3;
  bundler = bundler.override { inherit ruby; };
in
  stdenv.mkDerivation {
    name = "name";
    buildInputs = [ ruby bundler ];
  }
```
