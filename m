From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC-8.0.1: Loading temp shared object failed
Date: Sun, 09 Oct 2016 19:54:31 +0000
Message-ID: <18558.c252508463@nixpkgs.nixlore.dev>
In-Reply-To: <18558@nixpkgs.nixlore.dev>
References: <18558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18558#issuecomment-252508463
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin thanks for the tip! With [the following change](https://github.com/LumiGuide/haskell-opencv/commit/5ea490af7662fe74b3740619963d37f1fd91e3d4) haskell-opencv is building successfully on nixos-16.09 with both nix-build and in nix-shell.  Note that the condition is needed because otherwise I get the following error:

```
error: anonymous function at 
/nix/store/...-nixpkgs-9edd431/pkgs/development/haskell-modules/generic-builder.nix:5:1 
called with unexpected argument ‘hardeningDisable’
```

@peti thanks!
