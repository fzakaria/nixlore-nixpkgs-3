From: "mikael-andersson" <mikael-andersson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proper way of creating a hook for network devices?
Date: Sun, 05 Feb 2017 19:42:28 +0000
Message-ID: <21920.c277543494@nixpkgs.nixlore.dev>
In-Reply-To: <21920@nixpkgs.nixlore.dev>
References: <21920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21920#issuecomment-277543494
X-GitHub-Login: mikael-andersson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the late reply.

Do you really mean that I should add my stuff to the existing 02overridedns script? I prefer not to do that since my stuff has nothing to do with DNS.

Anyhow, here is how I solved it. You are very welcome to give me feedback. I suspect there is a simpler way of doing it.

I added below, marked in bold text, to my configuration.nix

{ config, pkgs, lib, ... }:

**let
  wwan-upScript = pkgs.writeScript "wwan-up" (builtins.readFile "/home/mikael/Scripts/ModemManager/dispatcher.d/wwan-up");
  wwan-downScript = pkgs.writeScript "wwan-down" (builtins.readFile "/home/mikael/Scripts/ModemManager/dispatcher.d/wwan-down");
in**
{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];
...
  **environment.etc = with config.networking.networkmanager.basePackages; [
    { source = wwan-upScript; target = "NetworkManager/dispatcher.d/wwan-up"; }
    { source = wwan-downScript; target = "NetworkManager/dispatcher.d/wwan-down"; }
  ];**
...


I could of course have used only one script instead of two. Maybe I will change that.
