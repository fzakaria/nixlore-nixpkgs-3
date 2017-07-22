From: "AttilaVM" <AttilaVM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proper way of creating a hook for network devices?
Date: Sat, 22 Jul 2017 21:40:56 +0000
Message-ID: <21920.c317212183@nixpkgs.nixlore.dev>
In-Reply-To: <21920@nixpkgs.nixlore.dev>
References: <21920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21920#issuecomment-317212183
X-GitHub-Login: AttilaVM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

 I a had a similar hardship to setup dispatcher scripts, but modifying mikael-andersson code I solved it in a slightly different way:

Since I am newbie (just switched from Gentoo) please take it with a grain of salt.

```
{ config, pkgs, ... }:

let synergy_dispatcher = (builtins.readFile /etc/nixos/scripts/attila-notebook/dispatchers/synergy_client.sh);
in
{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];
...
networking = {
    wireless.enable = false; # disable wpa supplicant in favor of network manager
    networkmanager = {
      enable = true;
      dispatcherScripts = [ { source = synergy_dispatcher; } ];
    };
...
```
It works for me fine.

The effect:
A symbolic link become available at _/run/current-system/etc/NetworkManager/dispatcher.d_
which refers to my script in _/nix/store_
which has the permision: 444 So it is not executable. but still works

And I agree: Extending the included 02overridedns script to "append" other scripts is exactly the same kind of dirty fix, which I never want to do again in my systems, this is the very reason why I switched to NixOS.
