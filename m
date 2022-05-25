From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS for Pentesting Overview
Date: Wed, 25 May 2022 12:21:45 +0000
Message-ID: <81418.c1137172212@nixpkgs.nixlore.dev>
In-Reply-To: <81418@nixpkgs.nixlore.dev>
References: <81418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81418#issuecomment-1137172212
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`crackmapexec` is missing. I build a simple flake to run it, maybe someone wants to use it to put it into nixpkgs:
```nix
{
  description = "crackmapexec packaged using poetry2nix";

  inputs.flake-utils.url = "github:numtide/flake-utils";
  inputs.nixpkgs.url = "github:NixOS/nixpkgs";
  inputs.poetry2nix.url = "github:nix-community/poetry2nix";

  inputs.crackmapexec.url = "github:byt3bl33d3r/CrackMapExec";
  inputs.crackmapexec.flake = false;

  outputs = { self, nixpkgs, flake-utils, poetry2nix, crackmapexec }:
    (flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs { inherit system; };
      in
      {
        packages.default = pkgs.poetry2nix.mkPoetryApplication {
          projectDir = crackmapexec;
        };
      }));
}
```
