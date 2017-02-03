From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flexget: use html5lib 1.0b8
Date: Fri, 03 Feb 2017 16:23:00 +0000
Message-ID: <21543.c277292204@nixpkgs.nixlore.dev>
In-Reply-To: <21543@nixpkgs.nixlore.dev>
References: <21543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21543#issuecomment-277292204
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can install using a specific checkout of Nixpkgs with `nix-env` and with `fetchTarball`. How do you manage the programs you installed? If you have `default.nix` with something like
```
with import <nixpkgs> {};

let
  oldpkgs = import (fetchTarball https://github.com/NixOS/nixpkgs-channels/archive/nixos-14.12.tar.gz) {};
in pkgs.buildEnv { 
  name = "myEnv";
  paths = [
    firefox
    oldpkgs.flexget
  ];
}
```
you could install the env with `nix-env` instead of imperatively installing all packages.
