From: "edofic" <edofic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetch-bower fails fetching components when run under nix-build
Date: Mon, 23 Jan 2017 14:26:42 +0000
Message-ID: <18454.c274501098@nixpkgs.nixlore.dev>
In-Reply-To: <18454@nixpkgs.nixlore.dev>
References: <18454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18454#issuecomment-274501098
X-GitHub-Login: edofic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Figured it out. Git doesn't see SSL certificates. I made it run with this expression
```nix
let

  pkgs = import <nixpkgs> {};

in

  pkgs.stdenv.mkDerivation {
    name = "jq";
    src = ./.;
    buildInputs = with pkgs; [ nodePackages.bower2nix ];
    buildCommand = ''
      export SSL_CERT_FILE=${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt
      fetch-bower --out $out jquery
    '';
  }
```
I'll try to open a PR to fix this in nixpkgs. I'll also try to open a PR to bower2nix because there is a bug in it - missing SSL cert should not result in exit code 0.
