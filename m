From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request for `nix-build` to have a flag that disables the `checkPhase`.
Date: Sun, 19 May 2024 19:56:32 +0000
Message-ID: <55425.c2119343098@nixpkgs.nixlore.dev>
In-Reply-To: <55425@nixpkgs.nixlore.dev>
References: <55425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55425#issuecomment-2119343098
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anyway, this is a Nix issue, not Nixpkgs, so closing.

I thought the very concept of the checkPhase, or just phases in general, was not just nixpkgs but stdenv specific. How is it a nix issue?

A work-around for anyone who needs to rebuild an entire system from stdenv as fast as possible without checks:

```
nix build --impure --expr '
let
  disableCheckIfDeriv = deriv: (deriv.overrideAttrs or (_: deriv)) {doCheck = false; doInstallCheck = false;};
  p = import /your/nixpkgs {
    config = {replaceStdenv = {pkgs}: pkgs.fastStdenv; };
    overlays = [(self: builtins.mapAttrs (name: disableCheckIfDeriv))];
  };
in
  p.hello
'
```
