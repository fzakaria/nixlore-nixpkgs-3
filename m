From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Referencing a package from config.nix seems to imply a different stdenv
Date: Mon, 05 May 2014 20:54:45 +0000
Message-ID: <2530.c42238174@nixpkgs.nixlore.dev>
In-Reply-To: <2530@nixpkgs.nixlore.dev>
References: <2530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2530#issuecomment-42238174
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works if I define my `config.nix` like this:

``` nix
{ pkgs }:

{ packageOverrides = self: with pkgs; rec {

systemToolsEnv = pkgs.buildEnv {
    name = "systemTools";
    paths = [
      coreutils findutils gnused gnutar httrack iperf mosh mtr multitail
      p7zip parallel pdnsd gnupg pinentry pv rsync silver-searcher socat
      stow watch xz
    ];
  };

}; }
```

I recommend that this be documented on the following page:

```
https://nixos.org/wiki/Nix_Modifying_Packages#Creating_a_config.nix_File
```
