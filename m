From: "polynomial" <polynomial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add allowedTCPPorts for opening firewall ports
Date: Mon, 05 Oct 2015 18:40:23 +0000
Message-ID: <10197.c145626389@nixpkgs.nixlore.dev>
In-Reply-To: <10197@nixpkgs.nixlore.dev>
References: <10197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10197#issuecomment-145626389
X-GitHub-Login: polynomial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I may have missed conveying the initial motivation. When looking through the packages and finding a couple other services that do it this way (like the minecraft example above: https://github.com/NixOS/nixpkgs/blob/0761f81da71fc6a940c7f51129b6c7717db78e87/nixos/modules/services/games/minecraft-server.nix#L68-L71 ). So instead of:

```
services.minecraft-server.enable = true;
networking.firewall.allowedTCPPorts = [ 26655 ];
```

You have:

```
services.minecraft-server.enable = true;
services.minecraft-server.openFirewall = true;
```

This seems like a desirable approach to use for all modules. Is there a reason we wouldn't want to keep all the logic for whats done to enable the module inside the modules configuration name space?
