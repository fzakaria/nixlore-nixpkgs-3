From: "Quarub" <Quarub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: octave cannot read image (imread)
Date: Sat, 02 Feb 2019 17:04:01 +0000
Message-ID: <54929.c459981025@nixpkgs.nixlore.dev>
In-Reply-To: <54929@nixpkgs.nixlore.dev>
References: <54929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54929#issuecomment-459981025
X-GitHub-Login: Quarub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to get a working version by simply saving the `default.nix` of octave and building it myself.
When doing
```
nix repl
nix-repl> :l <nixpkgs>
nix-repl> octave.drvAttrs.buildInputs
```
I get a `null` where the derivation for `graphicsmagick` should be. When looking at it via
```
nix repl
nix-repl> (import ./pack.nix).myoctave.drvAttrs.buildInputs
```
where `pack.nix` is
```
with import <nixpkgs> {};
{
  myoctave = pkgs.callPackage ./default.nix {};
}
```
and  `default.nix` is the one of octave, then the  `graphicsmagick` derivation is in the `buildInputs`.

What causes this behaviour?
