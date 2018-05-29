From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Question] How to enable a service from a different channel
Date: Tue, 29 May 2018 19:53:12 +0000
Message-ID: <41212.c392921123@nixpkgs.nixlore.dev>
In-Reply-To: <41212@nixpkgs.nixlore.dev>
References: <41212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41212#issuecomment-392921123
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to disable the module and import it from the other channel, i.e.
```
{ config, pkgs, lib, ... }:

let
  unstable = import <nixos-unstable> { };
in
{
  imports = [ <nixos/modules/services/web-servers/caddy.nix> ];
  disabledModules = [ "services/web-servers/caddy.nix" ];
}
```
I think it than uses the package from the "normal" channel, so you need to override that aswell (either as in the next example or via an overlay).

If you want to change the channel for an unfree package, you need to allow unfree packages for the unstable channel as well, i.e.
```
let
  baseconfig = { allowUnfree = true; };
  unstable = import <nixos-unstable> { config = baseconfig; };
in
{
  imports = [ <nixos-unstable/nixos/modules/services/networking/unifi.nix> ];

  disabledModules = [ "services/networking/unifi.nix" ];

  nixpkgs.config = baseconfig // {
    packageOverrides = pkgs: {
      unifi = unstable.unifi;
    }; 
  };
};
```
