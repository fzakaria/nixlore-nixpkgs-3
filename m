From: "edofic" <edofic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetch-bower fails fetching components when run under nix-build
Date: Mon, 23 Jan 2017 13:57:33 +0000
Message-ID: <18454.c274494023@nixpkgs.nixlore.dev>
In-Reply-To: <18454@nixpkgs.nixlore.dev>
References: <18454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18454#issuecomment-274494023
X-GitHub-Login: edofic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running
```sh
nix-shell --pure -p nodePackages.bower2nix --command "fetch-bower -o out jquery"
```
produces correct result while `nix-build`-ing the following
```nix
let

  pkgs = import <nixpkgs> {};

in

  pkgs.stdenv.mkDerivation {
    name = "jq";
    buildInputs = with pkgs; [ nodePackages.bower2nix ];
    buildCommand = ''
      fetch-bower -o $out jquery
    '';
  }
```
produces an output without jquery (just meta data)
