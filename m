From: "nozpheratu" <nozpheratu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add bisq
Date: Fri, 30 Apr 2021 03:17:27 +0000
Message-ID: <69807.c829766568@nixpkgs.nixlore.dev>
In-Reply-To: <69807@nixpkgs.nixlore.dev>
References: <69807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69807#issuecomment-829766568
X-GitHub-Login: nozpheratu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emmanuelrosa I tried that and get the same error, is there a specific version I need to pin?
```
{ config, pkgs, ... }:
   
   let
     unstable = import <nixos-unstable> { config = { allowUnfree = true; }; };
     
   in {
     environment.systemPackages = with pkgs; [
       nur.repos.emmanuelrosa.bisq-desktop
       ...
    ];
 }
 
 nixpkgs.config = {
    packageOverrides = pkgs: {
      nur =  { pkgs = unstable; };
    };
  };
```
