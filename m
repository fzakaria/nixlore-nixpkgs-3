From: "Th0rgal" <Th0rgal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.discordpy: 1.2.4 -> 1.2.5, enable, add import checks
Date: Sat, 11 Jan 2020 13:42:06 +0000
Message-ID: <77465.c573318021@nixpkgs.nixlore.dev>
In-Reply-To: <77465@nixpkgs.nixlore.dev>
References: <77465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77465#issuecomment-573318021
X-GitHub-Login: Th0rgal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, thank you for the PR! I tried to install it but it didn't work though. :(
I cloned your file discordpy.nix into my .config/nixpkgs folder (home-manager) and I tried to build it that way:
```
let
  my-python-packages = python-packages: with python-packages; [
    aiohttp
    pywal
    pygame
    pillow
    requests
    (pkgs.callPackage ./discordpy.nix)
  ];
  python-with-my-packages = python3.withPackages my-python-packages;
```
I've got the other packages but not discordpy: I'm not able to use import discord.
Did I do something wrong?
Here is my entire configuration: https://github.com/Th0rgal/zeus-nix-home

Thank you!

edit: sorry it was my fault, I forgot the braces
