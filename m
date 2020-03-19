From: "kwannoel" <kwannoel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraft-launcher: fix broken url
Date: Thu, 19 Mar 2020 15:05:51 +0000
Message-ID: <81450.c601231190@nixpkgs.nixlore.dev>
In-Reply-To: <81450@nixpkgs.nixlore.dev>
References: <81450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81450#issuecomment-601231190
X-GitHub-Login: kwannoel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh sorry, didn't realize it wasn't merged. I can't download from the current URL, I'll try to figure out why.

When it didnt work I used this as a workaround to pull the latest tarball, this may help @jacereda :
```
{ config, lib, pkgs, ... }:

let minecraft = pkgs.minecraft.overrideAttrs (oldAttrs: rec {
    version = "0.0.0.0";
    src = builtins.fetchurl {
      url = "https://launcher.mojang.com/download/Minecraft.tar.gz";
      sha256 = "1cd0mpxqmci3m3y1xh5nbx68z69v0x1jyzc07siwfbxqkrlrddj9";
    };
    });

  in { environment.systemPackages = [ minecraft ]; }
```
