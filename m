From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: add hostname to /etc/hosts by default, simplify
Date: Mon, 24 Sep 2018 07:45:06 +0000
Message-ID: <47241.c423897175@nixpkgs.nixlore.dev>
In-Reply-To: <47241@nixpkgs.nixlore.dev>
References: <47241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47241#issuecomment-423897175
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nah, mkBefore/mkAfter don't work here
```
{ config, lib, ... }:
let
    inherit (lib) optionalAttrs;
    cfg = config.networking;
    oxijPR = {
        networking.hosts = {
            "127.0.0.1" = [ "localhost" ];
        } // optionalAttrs (cfg.hostName != "") {
            "127.0.1.1" = [ cfg.hostName ];
        } // optionalAttrs cfg.enableIPv6 {
            "::1" = [ "localhost" ];
        };
    };
    correctOrderOverride = {
        networking.hosts = lib.mkBefore {
            "4.0.0.0" = [ "localhost" ];
            "10.0.0.0" = [ "localhost" ];
        };
    };
in {
    imports = [
        oxijPR
        correctOrderOverride
    ];
}
```
result is
```
$ nix-instantiate -I nixos-config=$PWD/hosts.nix --eval -E 'with import <nixpkgs/nixos> { }; config.networking.hosts'
{ "10.0.0.0" = <CODE>; "127.0.0.1" = <CODE>; "127.0.1.1" = <CODE>; "4.0.0.0" = <CODE>; "::1" = <CODE>; }
```
