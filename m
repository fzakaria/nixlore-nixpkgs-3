From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: glXChooseVisual failed
Date: Sun, 02 Apr 2023 15:28:32 +0000
Message-ID: <47932.c1493372441@nixpkgs.nixlore.dev>
In-Reply-To: <47932@nixpkgs.nixlore.dev>
References: <47932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47932#issuecomment-1493372441
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also ran into this (Intel graphics on nixos-unstable), but it was fixed by copying some config to my global configuration.nix from another machine:
```
    programs.steam = {    
      enable = true;
      remotePlay.openFirewall = true;
      dedicatedServer.openFirewall = true;
    };                                                   
    nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
      "steam"                                            
      "steam-original"              
      "steam-runtime"                   
      "steam-run"                                
    ];   
```
I don't know if this will help others, and I suspect not all of this is necessary, but it's the config I had on the first machine and it Worked For Me.
