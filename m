From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docs: add examples of overriding attrsets and functions
Date: Wed, 04 Jul 2018 13:44:39 +0000
Message-ID: <5725.c402483673@nixpkgs.nixlore.dev>
In-Reply-To: <5725@nixpkgs.nixlore.dev>
References: <5725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5725#issuecomment-402483673
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been playing around with `overrideAttrs`, and I noticed that changing 1 small thing in a package such as adding an extra `postPhases` involves rebuilding the whole thing from scratch.

```nix
{
  pkgs ? import (fetchTarball https://github.com/NixOS/nixpkgs-channels/archive/be1461fc0ab29c45c69e7b2c2097c887750e4fe0.tar.gz) {}
}:
  with pkgs;
  let
    stack-nix = stack.overrideAttrs (oldAttrs: {
      buildInputs = oldAttrs.buildInputs ++ [ makeWrapper ];
      postPhases = (pkgs.lib.attrByPath [ "postPhases" ] [] oldAttrs) ++ [ "stackNixWrapPhase" ];
      stackNixWrapPhase = ''
        wrapProgram $out/bin/stack --add-flags '--nix'
      '';
    });
    # stack-nix = stack;
  in
    (haskell.lib.buildStackProject.override { stack = stack-nix; }) {
      name = "stack-test";
      buildInputs = [];
    }
```
