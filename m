From: "charles-cooper" <charles-cooper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch --upgrade fails with infinite recursion encountered
Date: Thu, 07 May 2015 17:53:17 +0000
Message-ID: <7707.c99959571@nixpkgs.nixlore.dev>
In-Reply-To: <7707@nixpkgs.nixlore.dev>
References: <7707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7707#issuecomment-99959571
X-GitHub-Login: charles-cooper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

comparing the diff between master and 14.12 release as well as referencing
https://github.com/NixOS/nixpkgs/pull/6794
https://github.com/NixOS/nixpkgs/issues/7250
https://github.com/NixOS/nixpkgs/commit/9647a72835f1fc0ef62fb25f249b5631c5869431

Led to me manually modifying /etc/nixos/amazon-base-config.nix from
from
```
{ modulePaths ...}:
{
  imports = [ "${modulesPath}/virtualisation/amazon-image.nix" ];
  services.journald.rateLimitBurst = 0;
}
```
to
```
{ config, pkgs, lib, ...}:
{
  imports = [ <nixpkgs/nixos/modules/virtualisation/amazon-config.nix> ];
  services.journald.rateLimitBurst = 0;
}
```
Now the upgrade happens successfully
