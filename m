From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerized Haskell app crashes: getProtocolByName: does not exist (no such protocol name: udp)
Date: Sun, 28 Aug 2016 21:05:32 +0000
Message-ID: <18038.c242999307@nixpkgs.nixlore.dev>
In-Reply-To: <18038@nixpkgs.nixlore.dev>
References: <18038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18038#issuecomment-242999307
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rlupton20 the API is meant to be unstable. It hasn't been changed significantly for a while, though.

You should be able to change your expression to only using a NixOS configuration:
``` nix
myConfig =
  systemConfig = {
    environment.systemPackages = [ node ];
  };

eval = import <nixos/lib/eval-config.nix> {
  modules = [
    minimalDocker
    myConfig
  ];
};
```
