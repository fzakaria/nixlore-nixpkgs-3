From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.mysql.package needs to be set, but does not appear in man configuration.nix
Date: Wed, 18 Nov 2015 16:35:21 +0000
Message-ID: <10917.c157770339@nixpkgs.nixlore.dev>
In-Reply-To: <10917@nixpkgs.nixlore.dev>
References: <10917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10917#issuecomment-157770339
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mucaho:

``` nix
{ config, pkgs, ... }:
{
  services.mysql = { 
    enable = true; 
    extraOptions = ''
      max_allowed_packet = 64M
    '';
    package = pkgs.mysql;
  };
}
```

is working for me.
