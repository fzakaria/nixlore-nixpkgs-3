From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flexget: use html5lib 1.0b8
Date: Sat, 11 Feb 2017 10:16:12 +0000
Message-ID: <21543.c279134682@nixpkgs.nixlore.dev>
In-Reply-To: <21543@nixpkgs.nixlore.dev>
References: <21543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21543#issuecomment-279134682
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@spiderbit:

(I guess that tarball points to the latest version, which is not what you want.)

Here is what you do:

1. Find the git commit of the working NixOS generation. The git commit is the last bit from ```nixos-version```. Or if you're not currently running the "good" generation, and don't want to reboot into it just for finding the commit, run ```nix-store --gc --print-roots | grep system```.
2. Update ```/etc/nixos/configuration.nix```:
```
  environment.systemPackages = with pkgs; [
    (let
       oldpkgs = import (fetchTarball https://github.com/NixOS/nixpkgs/archive/<THE_COMMIT>.tar.gz) {};
     in
       oldpkgs.pythonPackages.flexget
    )
  ];
```
EDIT: typo
