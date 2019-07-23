From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] RFC: Emacs 27 derivation
Date: Tue, 23 Jul 2019 20:08:09 +0000
Message-ID: <65300.c514364273@nixpkgs.nixlore.dev>
In-Reply-To: <65300@nixpkgs.nixlore.dev>
References: <65300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65300#issuecomment-514364273
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This expression works without duplicating the entire file:
``` nix
{ pkgs ? import <nixpkgs> {}
, lib ? pkgs.lib
}:

let
  rev = "dfb0ba79b5f41ca6fed25a03d2a5cd6996ec4753";
  sha256 = "0cr8mlcxyib4rd8xj65hb1wxwlmppgg4823z7h3dbbxi273gz5b0";

in (pkgs.emacs.override { srcRepo = true; }).overrideAttrs(old: rec {
  name = "emacs-${version}";
  version = builtins.substring 0 7 rev;

  src = pkgs.fetchFromGitHub {
    owner = "emacs-mirror";
    repo = "emacs";
    inherit sha256 rev;
  };

  patches = [
    ./clean-env.patch
    (lib.elemAt old.patches 1)
  ];

})
```
