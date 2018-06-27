From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam / steam-run: make it possible / document how to override steamrt dependencies
Date: Wed, 27 Jun 2018 12:55:34 +0000
Message-ID: <32881.c400661612@nixpkgs.nixlore.dev>
In-Reply-To: <32881@nixpkgs.nixlore.dev>
References: <32881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32881#issuecomment-400661612
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@uwap I've tried your solution and `** ERROR ** Missing library libz.so.1` still appears. My `LD_LIBRARY_PATH` is `/run/opengl-driver/lib` on NixOS.

My steam.nix looks like this. Do you know what I might be doing wrong?
```
{ config, pkgs, ... }:

{
  nixpkgs.config.packageOverrides = pkgs: {
    steam = pkgs.steam.override {
     extraPkgs = pkgs: with pkgs; [
         zlib
       ];
     };
  };
}
```
