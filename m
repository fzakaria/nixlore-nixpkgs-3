From: "MrSorcus" <MrSorcus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to add modules to Nginx?
Date: Thu, 12 Apr 2018 20:32:22 +0000
Message-ID: <38868.c380935413@nixpkgs.nixlore.dev>
In-Reply-To: <38868@nixpkgs.nixlore.dev>
References: <38868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38868#issuecomment-380935413
X-GitHub-Login: MrSorcus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tilpner and how can i add this into overlays?
```Nix
{ pkgs, ... }:

final: previous: {
        nginxMainline = (previous.nginxMainline.override {
                withMail = true;
                modules = [ pkgs.nginxModules.brotli ];
        }).overrideAttrs(oldAttrs: with previous; rec {
                name = "nginx";
                version = "1.13.11";

                src = fetchurl {
                        url = "http://nginx.org/download/nginx-${version}.tar.gz";
                        sha256 = "01bgld6pv9sms9bsmx863yqw2hnivxhn91xs6imqklj48sbrqy9m";
                };
        });
}
```
It doesn't work...
```
error: infinite recursion encountered, at undefined position
(use '--show-trace' to show detailed location information)
building Nix...
```
