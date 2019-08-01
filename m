From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt applications fail due to xcb plugin mismatch
Date: Thu, 01 Aug 2019 02:59:11 +0000
Message-ID: <24256.c517098713@nixpkgs.nixlore.dev>
In-Reply-To: <24256@nixpkgs.nixlore.dev>
References: <24256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24256#issuecomment-517098713
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey I was just struggling with this for a few hours trying to run VirtualBox.
This has some obvious flaws that will not make this a great solution for everybody; but if you're in a bind you can give this a shot.

My fix was :
```nix
# In `configuration.nix`
{ config, lib, pkgs, options, ... }:
{
  virtualisation.virtualbox.host.enable = true;
  environment.pathsToLink = ["${pkgs.xorg.libxcb}/lib/"];
}
```
