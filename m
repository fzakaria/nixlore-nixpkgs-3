From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to add modules to Nginx?
Date: Thu, 12 Apr 2018 20:16:15 +0000
Message-ID: <38868.c380931099@nixpkgs.nixlore.dev>
In-Reply-To: <38868@nixpkgs.nixlore.dev>
References: <38868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38868#issuecomment-380931099
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this in my config, to use the openresty/lua module:
```nix
{ pkgs, ... }: {
  services.nginx.package = pkgs.nginx.override {
    modules = with pkgs.nginxModules; [ lua ];
  };
}
```
You can build it outside with
```sh
$ nix-build -E 'with import <nixpkgs> {}; nginx.override { modules = [ nginxModules.lua ]; }'
```
