From: "thblt" <thblt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling the SLiM display manager is stateful and breaks later enabling the xpra DM
Date: Mon, 13 Aug 2018 18:28:49 +0000
Message-ID: <44941.c412617959@nixpkgs.nixlore.dev>
In-Reply-To: <44941@nixpkgs.nixlore.dev>
References: <44941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44941#issuecomment-412617959
X-GitHub-Login: thblt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it's just that the default value of services.displayManager.slim.enable is true.

According to the options search engine, that's not the case, but it may not be up-to-date.  But there's still a bit of state, because you only need to explicitely disable SLiM *once*.  Once nixos-rebuild succeeds, the explicit disable can be removed from configuration.nix.

To be clear, given the following three variants of configuration.nix:

``` nix
# configuration.nix, variant A
services.displayManager.slim.enable = true;
```

``` nix
# configuration.nix, variant B
services.displayManager.prax.enable = true;
```

``` nix
# configuration.nix, variant C
services.displayManager.slim.enable = false;
services.displayManager.prax.enable = true;
```
 
variant B fails to build if last nixos-rebuild was variant A, but builds successfully if A was followed by C.  

To put it otherwise: in the order A -> B -> C -> B, the first build of B fails, the second works.
